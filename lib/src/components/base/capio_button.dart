import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';
import 'capio_interactive.dart';
import '../../theme/capio_colors.dart';

enum CapioButtonVariant { primary, secondary, outline, ghost, destructive }

enum CapioButtonSize { sm, md, lg, icon }

class CapioButton extends StatelessWidget {
  final String? text;
  final Widget? icon;
  final VoidCallback? onPressed;
  final CapioButtonVariant variant;
  final CapioButtonSize size;
  final bool isLoading;
  final String? semanticLabel;

  const CapioButton({
    super.key,
    this.text,
    this.icon,
    this.onPressed,
    this.variant = CapioButtonVariant.primary,
    this.size = CapioButtonSize.md,
    this.isLoading = false,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    // Derived theme properties
    Color backgroundColor;
    Color foregroundColor;
    Color? borderSideColor;

    switch (variant) {
      case CapioButtonVariant.primary:
        backgroundColor = theme.primary;
        foregroundColor = theme.primaryForeground;
        break;
      case CapioButtonVariant.secondary:
        backgroundColor = theme.secondary;
        foregroundColor = theme.secondaryForeground;
        break;
      case CapioButtonVariant.outline:
        backgroundColor = CapioColors.transparent; // transparent
        foregroundColor = theme.primary;
        borderSideColor = theme.border;
        break;
      case CapioButtonVariant.ghost:
        backgroundColor = CapioColors.transparent; // transparent
        foregroundColor = theme.primary;
        break;
      case CapioButtonVariant.destructive:
        backgroundColor = theme.destructive;
        foregroundColor = theme.destructiveForeground;
        break;
    }

    final double height;
    final EdgeInsets padding;
    final TextStyle textStyle;

    switch (size) {
      case CapioButtonSize.sm:
        height = 36.0;
        padding = const EdgeInsets.symmetric(horizontal: 16.0);
        textStyle = CapioTypography.labelSmall.copyWith(color: foregroundColor);
        break;
      case CapioButtonSize.md:
        height = 44.0;
        padding = const EdgeInsets.symmetric(horizontal: 20.0);
        textStyle = CapioTypography.label.copyWith(color: foregroundColor);
        break;
      case CapioButtonSize.lg:
        height = 52.0;
        padding = const EdgeInsets.symmetric(horizontal: 24.0);
        textStyle = CapioTypography.labelLarge.copyWith(color: foregroundColor);
        break;
      case CapioButtonSize.icon:
        height = 44.0;
        padding = EdgeInsets.zero;
        textStyle = CapioTypography.label;
        break;
    }

    final bool isDisabled = onPressed == null || isLoading;

    Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          IconTheme(
            data: IconThemeData(
              color: foregroundColor,
              size: size == CapioButtonSize.sm ? 16 : 20,
            ),
            child: icon!,
          ),
          if (text != null && size != CapioButtonSize.icon)
            const SizedBox(width: 8.0),
        ],
        if (text != null && size != CapioButtonSize.icon)
          Text(text!, style: textStyle),
      ],
    );

    return CapioInteractive(
      disabled: isDisabled,
      onTap: isDisabled ? null : onPressed,
      semanticLabel: semanticLabel ?? text,
      focusBorderRadius: CapioBorderRadius.md,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: height,
        width: size == CapioButtonSize.icon ? height : null,
        padding: size == CapioButtonSize.icon ? EdgeInsets.zero : padding,
        decoration: BoxDecoration(
          color: isDisabled ? theme.muted : backgroundColor,
          borderRadius: CapioBorderRadius.md,
          border: borderSideColor != null
              ? Border.all(color: isDisabled ? theme.border : borderSideColor)
              : null,
        ),
        alignment: Alignment.center,
        child: Opacity(opacity: isDisabled ? 0.5 : 1.0, child: content),
      ),
    );
  }
}
