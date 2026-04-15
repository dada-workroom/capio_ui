import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_colors.dart';
import '../../theme/capio_typography.dart';

enum CapioBadgeVariant { defaultVariant, secondary, outline, destructive }

class CapioBadge extends StatelessWidget {
  final Widget child;
  final CapioBadgeVariant variant;

  const CapioBadge({
    super.key,
    required this.child,
    this.variant = CapioBadgeVariant.defaultVariant,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    Color backgroundColor;
    Color foregroundColor;
    Color? borderSideColor;

    switch (variant) {
      case CapioBadgeVariant.defaultVariant:
        backgroundColor = theme.primary;
        foregroundColor = theme.primaryForeground;
        break;
      case CapioBadgeVariant.secondary:
        backgroundColor = theme.secondary;
        foregroundColor = theme.secondaryForeground;
        break;
      case CapioBadgeVariant.outline:
        backgroundColor = CapioColors.transparent; // transparent
        foregroundColor = theme.foreground;
        borderSideColor = theme.border;
        break;
      case CapioBadgeVariant.destructive:
        backgroundColor = theme.destructive;
        foregroundColor = theme.destructiveForeground;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: CapioBorderRadius.full,
        border: borderSideColor != null
            ? Border.all(color: borderSideColor)
            : null,
      ),
      child: DefaultTextStyle(
        style: CapioTypography.labelSmall.copyWith(
          color: foregroundColor,
          fontWeight: FontWeight.w600,
        ),
        child: IconTheme(
          data: IconThemeData(color: foregroundColor, size: 12),
          child: child,
        ),
      ),
    );
  }
}
