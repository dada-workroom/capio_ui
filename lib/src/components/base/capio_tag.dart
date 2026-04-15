import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';
import 'capio_interactive.dart';

class CapioTag extends StatelessWidget {
  final String label;
  final Widget? icon;
  final VoidCallback? onRemove;
  final VoidCallback? onTap;

  const CapioTag({
    super.key,
    required this.label,
    this.icon,
    this.onRemove,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    Widget content = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: theme.muted,
        borderRadius: CapioBorderRadius.sm,
        border: Border.all(color: theme.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            IconTheme(
              data: IconThemeData(color: theme.mutedForeground, size: 14),
              child: icon!,
            ),
            const SizedBox(width: 4.0),
          ],
          Text(
            label,
            style: CapioTypography.labelSmall.copyWith(color: theme.foreground),
          ),
          if (onRemove != null) ...[
            const SizedBox(width: 4.0),
            CapioInteractive(
              onTap: onRemove,
              pressedScale: 0.8,
              child: Container(
                padding: const EdgeInsets.all(2.0),
                decoration: BoxDecoration(
                  color: theme.border,
                  shape: BoxShape.circle,
                ),
                child: CustomPaint(
                  size: const Size(8, 8),
                  painter: _CloseIconPainter(color: theme.foreground),
                ),
              ),
            ),
          ],
        ],
      ),
    );

    if (onTap != null) {
      return CapioInteractive(onTap: onTap, child: content);
    }

    return content;
  }
}

class _CloseIconPainter extends CustomPainter {
  final Color color;

  _CloseIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(const Offset(0, 0), Offset(size.width, size.height), paint);
    canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant _CloseIconPainter oldDelegate) =>
      color != oldDelegate.color;
}
