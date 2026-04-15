import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import '../../theme/capio_theme.dart';

class CapioInputBar extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSubmitted;
  final Widget? leading;
  final String? hintText;
  final String? ghostText;
  final bool showGhost;
  final Widget? trailing;
  final Widget? toolbar;
  final bool isVisible;
  final int minLines;
  final int maxLines;
  final TextInputType keyboardType;
  final EdgeInsetsGeometry? inputPadding;

  const CapioInputBar({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onSubmitted,
    this.leading,
    this.hintText,
    this.ghostText,
    this.showGhost = false,
    this.trailing,
    this.toolbar,
    this.isVisible = true,
    this.minLines = 1,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.inputPadding,
  });

  @override
  State<CapioInputBar> createState() => _CapioInputBarState();
}

class _CapioInputBarState extends State<CapioInputBar>
    with WidgetsBindingObserver {
  bool _isKeyboardFullyUp = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    if (mounted) setState(() {});
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    final bottomInset = WidgetsBinding
        .instance
        .platformDispatcher
        .views
        .first
        .viewInsets
        .bottom;
    final isUp = bottomInset > 100;
    if (_isKeyboardFullyUp != isUp) {
      setState(() {
        _isKeyboardFullyUp = isUp;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final typography = context.capioTypography;

    return AnimatedSlide(
      offset: widget.isVisible ? Offset.zero : const Offset(0, 1),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOutCubic,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Toolbar
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            switchInCurve: Curves.easeInOutCubic,
            switchOutCurve: Curves.easeInOutCubic,
            transitionBuilder: (child, animation) => SizeTransition(
              sizeFactor: animation,
              axisAlignment: -1.0,
              child: child,
            ),
            child:
                (widget.focusNode.hasFocus &&
                    _isKeyboardFullyUp &&
                    widget.toolbar != null)
                ? widget.toolbar!
                : const SizedBox(height: 0),
          ),

          // Input Main
          Container(
            decoration: BoxDecoration(
              color: theme.background,
              border: Border(top: BorderSide(color: theme.border, width: 1)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: theme.muted,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding:
                          widget.inputPadding ??
                          const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 2,
                          ),
                      child: Row(
                        crossAxisAlignment: widget.maxLines > 1
                            ? CrossAxisAlignment.start
                            : CrossAxisAlignment.center,
                        children: [
                          if (widget.leading != null) ...[
                            Padding(
                              padding: EdgeInsets.only(
                                top: widget.maxLines > 1 ? 10 : 0,
                              ),
                              child: widget.leading!,
                            ),
                            const SizedBox(width: 8),
                          ],
                          Expanded(
                            child: Stack(
                              alignment: Alignment.centerLeft,
                              children: [
                                if (widget.controller.text.isEmpty &&
                                    !widget.focusNode.hasFocus &&
                                    widget.hintText != null)
                                  Text(
                                    widget.hintText!,
                                    style: typography.body.copyWith(
                                      color: theme.mutedForeground,
                                    ),
                                  ),
                                EditableText(
                                  controller: widget.controller,
                                  focusNode: widget.focusNode,
                                  style: typography.body.copyWith(
                                    color: theme.foreground,
                                  ),
                                  cursorColor: theme.foreground,
                                  backgroundCursorColor: theme.muted,
                                  onSubmitted: (_) => widget.onSubmitted(),
                                  textInputAction: widget.maxLines > 1
                                      ? TextInputAction.newline
                                      : TextInputAction.done,
                                  keyboardType: widget.keyboardType,
                                  minLines: widget.minLines,
                                  maxLines: widget.maxLines,
                                  selectionColor: theme.foreground.withValues(
                                    alpha: 0.2,
                                  ),
                                  // Fallback to basic selection controls for purity
                                  selectionControls: emptyTextSelectionControls,
                                  cursorWidth: 2,
                                  cursorRadius: const Radius.circular(1),
                                  paintCursorAboveText: true,
                                ),
                                if (widget.showGhost &&
                                    widget.ghostText != null)
                                  IgnorePointer(
                                    child: RichText(
                                      text: TextSpan(
                                        style: typography.body.copyWith(
                                          color: theme.foreground,
                                        ),
                                        children: [
                                          // Invisible text to align ghost
                                          TextSpan(
                                            text: widget.controller.text,
                                            style: const TextStyle(
                                              color: Color(0x00000000),
                                            ),
                                          ),
                                          const TextSpan(text: ' '),
                                          TextSpan(
                                            text: widget.ghostText!,
                                            style: typography.body.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: theme.mutedForeground
                                                  .withValues(alpha: 0.4),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (widget.trailing != null) ...[
                    const SizedBox(width: 12),
                    widget.trailing!,
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
