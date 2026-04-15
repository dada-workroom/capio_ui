import 'dart:async';
import 'package:flutter/widgets.dart';
import '../../theme/capio_theme.dart';

enum CapioToastType { info, success, error }

class CapioToast extends StatefulWidget {
  final String message;
  final CapioToastType type;
  final Widget? icon;

  const CapioToast({
    super.key,
    required this.message,
    this.type = CapioToastType.info,
    this.icon,
  });

  static void show(
    BuildContext context,
    String message, {
    CapioToastType type = CapioToastType.info,
    Widget? icon,
    Duration duration = const Duration(seconds: 3),
  }) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (context) => _ToastOverlay(
        message: message,
        type: type,
        icon: icon,
        onDismiss: () => entry.remove(),
        duration: duration,
      ),
    );

    overlay.insert(entry);
  }

  @override
  State<CapioToast> createState() => _CapioToastState();
}

class _CapioToastState extends State<CapioToast> {
  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final typography = context.capioTypography;

    return Container(
      decoration: BoxDecoration(
        color: theme.foreground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.border.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.icon != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: widget.icon!,
            ),
          Flexible(
            child: Text(
              widget.message,
              style: typography.bodySmall.copyWith(
                color: theme.background,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

class _ToastOverlay extends StatefulWidget {
  final String message;
  final CapioToastType type;
  final Widget? icon;
  final VoidCallback onDismiss;
  final Duration duration;

  const _ToastOverlay({
    required this.message,
    required this.type,
    this.icon,
    required this.onDismiss,
    required this.duration,
  });

  @override
  State<_ToastOverlay> createState() => _ToastOverlayState();
}

class _ToastOverlayState extends State<_ToastOverlay> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _offset = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();

    Timer(widget.duration, () async {
      if (mounted) {
        await _controller.reverse();
        widget.onDismiss();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: FadeTransition(
            opacity: _opacity,
            child: SlideTransition(
              position: _offset,
              child: CapioToast(
                message: widget.message,
                type: widget.type,
                icon: widget.icon,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
