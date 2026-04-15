import 'package:flutter/widgets.dart';

import 'capio_colors.dart';

class CapioThemeData {
  final Color background;
  final Color foreground;
  final Color primary;
  final Color primaryForeground;
  final Color secondary;
  final Color secondaryForeground;
  final Color muted;
  final Color mutedForeground;
  final Color border;
  final Color input;
  final Color destructive;
  final Color destructiveForeground;
  final Color success;
  final Color successForeground;
  final Color warning;
  final Color warningForeground;
  final Color info;
  final Color infoForeground;
  final Color accent;

  const CapioThemeData({
    required this.background,
    required this.foreground,
    required this.primary,
    required this.primaryForeground,
    required this.secondary,
    required this.secondaryForeground,
    required this.muted,
    required this.mutedForeground,
    required this.border,
    required this.input,
    required this.destructive,
    required this.destructiveForeground,
    required this.success,
    required this.successForeground,
    required this.warning,
    required this.warningForeground,
    required this.info,
    required this.infoForeground,
    required this.accent,
  });

  bool get isDark => background.computeLuminance() < 0.5;

  factory CapioThemeData.light() {
    return const CapioThemeData(
      background: CapioColors.background,
      foreground: CapioColors.foreground,
      primary: CapioColors.primary,
      primaryForeground: CapioColors.primaryForeground,
      secondary: CapioColors.secondary,
      secondaryForeground: CapioColors.secondaryForeground,
      muted: CapioColors.muted,
      mutedForeground: CapioColors.mutedForeground,
      border: CapioColors.border,
      input: CapioColors.input,
      destructive: CapioColors.destructive,
      destructiveForeground: CapioColors.destructiveForeground,
      success: CapioColors.success,
      successForeground: CapioColors.successForeground,
      warning: CapioColors.warning,
      warningForeground: CapioColors.warningForeground,
      info: CapioColors.info,
      infoForeground: CapioColors.infoForeground,
      accent: CapioColors.info,
    );
  }

  factory CapioThemeData.dark() {
    return const CapioThemeData(
      background: CapioColors.backgroundDark,
      foreground: CapioColors.foregroundDark,
      primary: CapioColors.primaryDark,
      primaryForeground: CapioColors.primaryForegroundDark,
      secondary: CapioColors.secondaryDark,
      secondaryForeground: CapioColors.secondaryForegroundDark,
      muted: CapioColors.mutedDark,
      mutedForeground: CapioColors.mutedForegroundDark,
      border: CapioColors.borderDark,
      input: CapioColors.inputDark,
      destructive: CapioColors.destructiveDark,
      destructiveForeground: CapioColors.destructiveForegroundDark,
      success: CapioColors.success,
      successForeground: CapioColors.successForeground,
      warning: CapioColors.warning,
      warningForeground: CapioColors.warningForeground,
      info: CapioColors.info,
      infoForeground: CapioColors.infoForeground,
      accent: CapioColors.info,
    );
  }
}
