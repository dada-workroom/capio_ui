import 'dart:math' as math;
import 'package:capio_ui/src/theme/capio_theme.dart';
import 'package:flutter/widgets.dart';

class CapioLoadingIndicator extends StatefulWidget {
  final double size;
  final Color? color;

  const CapioLoadingIndicator({super.key, this.size = 24.0, this.color});

  @override
  State<CapioLoadingIndicator> createState() => _CapioLoadingIndicatorState();
}

class _CapioLoadingIndicatorState extends State<CapioLoadingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle: _controller.value * 2 * math.pi,
          child: CustomPaint(
            size: Size(widget.size, widget.size),
            painter: _LoadingPainter(color: widget.color ?? theme.primary),
          ),
        );
      },
    );
  }
}

class _LoadingPainter extends CustomPainter {
  final Color color;

  _LoadingPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final strokeWidth = size.width * 0.1;
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // Draw an arc
    canvas.drawArc(
      rect.deflate(strokeWidth / 2),
      0,
      1.5 * math.pi, // leaving a gap
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _LoadingPainter oldDelegate) =>
      color != oldDelegate.color;
}
