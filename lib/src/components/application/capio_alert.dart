import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';

enum CapioAlertVariant { defaultVariant, destructive }

class CapioAlert extends StatelessWidget {
  final Widget? icon;
  final String title;
  final String? description;
  final CapioAlertVariant variant;

  const CapioAlert({
    super.key,
    required this.title,
    this.description,
    this.icon,
    this.variant = CapioAlertVariant.defaultVariant,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    final Color borderColor = variant == CapioAlertVariant.destructive
        ? theme.destructive.withValues(alpha: 0.5)
        : theme.border;
    final Color textColor = variant == CapioAlertVariant.destructive
        ? theme.destructive
        : theme.foreground;

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: theme.background,
        borderRadius: CapioBorderRadius.md,
        border: Border.all(color: borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            IconTheme(
              data: IconThemeData(color: textColor, size: 20),
              child: icon!,
            ),
            const SizedBox(width: 12.0),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: CapioTypography.labelLarge.copyWith(color: textColor),
                ),
                if (description != null) ...[
                  const SizedBox(height: 4.0),
                  Text(
                    description!,
                    style: CapioTypography.bodySmall.copyWith(
                      color: theme.mutedForeground,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
