import 'package:flutter/widgets.dart';

import '../../theme/capio_theme.dart';
import '../../theme/capio_colors.dart';

enum CapioFeaturedIconVariant {
  primary,
  secondary,
  destructive,
  success,
  outline,
}

enum CapioFeaturedIconSize { sm, md, lg }

class CapioFeaturedIcon extends StatelessWidget {
  final Widget icon;
  final CapioFeaturedIconVariant variant;
  final CapioFeaturedIconSize size;
  final BoxShape shape;

  const CapioFeaturedIcon({
    super.key,
    required this.icon,
    this.variant = CapioFeaturedIconVariant.primary,
    this.size = CapioFeaturedIconSize.md,
    this.shape = BoxShape.circle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    // Determine sizes
    final double boxSize;
    final double iconSize;

    switch (size) {
      case CapioFeaturedIconSize.sm:
        boxSize = 32;
        iconSize = 16;
        break;
      case CapioFeaturedIconSize.md:
        boxSize = 40;
        iconSize = 20;
        break;
      case CapioFeaturedIconSize.lg:
        boxSize = 48;
        iconSize = 24;
        break;
    }

    // Determine colors
    Color bgColor;
    Color fgColor;
    Color? borderColor;

    switch (variant) {
      case CapioFeaturedIconVariant.primary:
        bgColor = theme.primary.withValues(alpha: 0.1);
        fgColor = theme.primary;
        break;
      case CapioFeaturedIconVariant.secondary:
        bgColor = theme.muted;
        fgColor = theme.foreground;
        break;
      case CapioFeaturedIconVariant.destructive:
        bgColor = theme.destructive.withValues(alpha: 0.1);
        fgColor = theme.destructive;
        break;
      case CapioFeaturedIconVariant.success:
        bgColor = const Color(
          0xFF10B981,
        ).withValues(alpha: 0.1); // Green equivalent
        fgColor = const Color(0xFF10B981);
        break;
      case CapioFeaturedIconVariant.outline:
        bgColor = CapioColors.transparent;
        fgColor = theme.foreground;
        borderColor = theme.border;
        break;
    }

    return Container(
      width: boxSize,
      height: boxSize,
      decoration: BoxDecoration(
        color: bgColor,
        shape: shape,
        borderRadius: shape == BoxShape.rectangle
            ? const BorderRadius.all(Radius.circular(8))
            : null,
        border: borderColor != null ? Border.all(color: borderColor) : null,
      ),
      child: Center(
        child: IconTheme(
          data: IconThemeData(color: fgColor, size: iconSize),
          child: icon,
        ),
      ),
    );
  }
}
