import 'package:capio_ui/src/theme/capio_theme.dart';
import 'package:capio_ui/src/utils/capio_feedback.dart';
import 'package:flutter/widgets.dart';

class CapioInteractive extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool disabled;
  final double pressedScale;
  final double hoverOpacity;
  final Duration animationDuration;
  final HitTestBehavior behavior;
  final String? semanticLabel;
  final BorderRadius? focusBorderRadius;
  final bool haptic;

  const CapioInteractive({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.disabled = false,
    this.pressedScale = 0.985,
    this.hoverOpacity = 0.85,
    this.animationDuration = const Duration(milliseconds: 75),
    this.behavior = HitTestBehavior.opaque,
    this.semanticLabel,
    this.focusBorderRadius,
    this.haptic = true,
  });

  @override
  State<CapioInteractive> createState() => _CapioInteractiveState();
}

class _CapioInteractiveState extends State<CapioInteractive>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;
  bool _isFocused = false;

  late final Map<Type, Action<Intent>> _actionMap = <Type, Action<Intent>>{
    ActivateIntent: CallbackAction<Intent>(
      onInvoke: (Intent intent) {
        if (widget.disabled || widget.onTap == null) return null;
        _handlePointerDown();
        Future.delayed(const Duration(milliseconds: 100), () {
          if (mounted) {
            _handlePointerUp();
          }
        });
        return null;
      },
    ),
  };

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
      value: 0.0,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: widget.pressedScale,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void didUpdateWidget(covariant CapioInteractive oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animationDuration != oldWidget.animationDuration) {
      _controller.duration = widget.animationDuration;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handlePointerDown([PointerDownEvent? event]) {
    if (widget.disabled || (widget.onTap == null && widget.onLongPress == null)) {
      return;
    }
    _controller.forward();
  }

  void _handlePointerUp([PointerUpEvent? event]) {
    if (widget.disabled) return;
    _controller.reverse();
  }

  void _handlePointerCancel([PointerCancelEvent? event]) {
    _controller.reverse();
  }

  void _handleFocusHighlight(bool hasFocus) {
    setState(() => _isFocused = hasFocus);
  }

  void _handleHoverHighlight(bool hasHover) {
    setState(() => _isHovered = hasHover);
  }

  @override
  Widget build(BuildContext context) {
    final bool isInteractive =
        !widget.disabled &&
        (widget.onTap != null || widget.onLongPress != null);
    final double opacity =
        _isHovered && isInteractive ? widget.hoverOpacity : 1.0;
    final theme = context.capioTheme;

    return Semantics(
      button: true,
      enabled: isInteractive,
      label: widget.semanticLabel,
      child: FocusableActionDetector(
        enabled: isInteractive,
        onShowFocusHighlight: _handleFocusHighlight,
        onShowHoverHighlight: _handleHoverHighlight,
        mouseCursor:
            isInteractive ? SystemMouseCursors.click : SystemMouseCursors.basic,
        actions: _actionMap,
        child: Listener(
          onPointerDown: _handlePointerDown,
          onPointerUp: _handlePointerUp,
          onPointerCancel: _handlePointerCancel,
          child: GestureDetector(
            behavior: widget.behavior,
            onTap:
                widget.onTap != null && !widget.disabled
                    ? () {
                        if (widget.haptic) {
                          CapioFeedback.selection();
                        }
                        widget.onTap!();
                      }
                    : null,
            onLongPress:
                widget.onLongPress != null && !widget.disabled
                    ? () {
                        if (widget.haptic) {
                          CapioFeedback.medium();
                        }
                        widget.onLongPress!();
                      }
                    : null,
            child: AnimatedOpacity(
              opacity: opacity,
              duration: widget.animationDuration,
              curve: Curves.easeInOut,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  foregroundDecoration:
                      _isFocused && isInteractive
                          ? BoxDecoration(
                              border: Border.all(color: theme.primary, width: 2),
                              borderRadius:
                                  widget.focusBorderRadius ??
                                  BorderRadius.circular(8),
                            )
                          : null,
                  child: widget.child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
