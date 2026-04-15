import 'package:flutter/widgets.dart';
import '../../theme/capio_theme.dart';
import '../base/capio_interactive.dart';

class CapioBanner extends StatelessWidget {
  final String title;
  final Widget icon;
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onDismiss;
  final Widget? dismissIcon;

  const CapioBanner({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
    this.onTap,
    this.onDismiss,
    this.dismissIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final typography = context.capioTypography;

    return CapioInteractive(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: theme.foreground.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: theme.border.withValues(alpha: 0.1)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: theme.accent.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: icon,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: typography.bodySmall.copyWith(
                      color: theme.mutedForeground,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 1),
                  child,
                ],
              ),
            ),
            if (onDismiss != null)
              CapioInteractive(
                onTap: onDismiss,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: dismissIcon ?? const Opacity(opacity: 0.5, child: Text("×")),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
