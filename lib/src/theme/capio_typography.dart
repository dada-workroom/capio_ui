import 'package:flutter/widgets.dart';

class CapioTypography {
  static CapioTypographyData of(BuildContext context) {
    return const CapioTypographyData();
  }

  static TextStyle get h1 => const CapioTypographyData().h1;
  static TextStyle get h2 => const CapioTypographyData().h2;
  static TextStyle get h3 => const CapioTypographyData().h3;
  static TextStyle get h4 => const CapioTypographyData().h4;
  static TextStyle get headerMedium => const CapioTypographyData().headerMedium;
  static TextStyle get sectionTitle => const CapioTypographyData().sectionTitle;
  static TextStyle get bodyLarge => const CapioTypographyData().bodyLarge;
  static TextStyle get body => const CapioTypographyData().body;
  static TextStyle get bodySmall => const CapioTypographyData().bodySmall;
  static TextStyle get labelLarge => const CapioTypographyData().labelLarge;
  static TextStyle get label => const CapioTypographyData().label;
  static TextStyle get labelSmall => const CapioTypographyData().labelSmall;
}

class CapioTypographyData {
  static const String _fontFamily = 'Inter';

  const CapioTypographyData();

  TextStyle get h1 => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
        height: 1.2,
      );

  TextStyle get h2 => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        height: 1.3,
      );

  TextStyle get h3 => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
        height: 1.4,
      );

  TextStyle get h4 => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        height: 1.5,
      );

  TextStyle get headerMedium => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        height: 1.5,
      );

  TextStyle get sectionTitle => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
        height: 1.4,
      );

  TextStyle get bodyLarge => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.2,
        height: 1.5,
      );

  TextStyle get body => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.1,
        height: 1.5,
      );

  TextStyle get bodySmall => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.4,
      );

  TextStyle get labelLarge => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.4,
      );

  TextStyle get label => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.4,
      );

  TextStyle get labelSmall => const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 10,
        fontWeight: FontWeight.w500,
        height: 1.4,
      );
}
