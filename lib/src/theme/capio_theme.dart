import 'package:flutter/widgets.dart';

import 'capio_theme_data.dart';
import 'capio_typography.dart';

class CapioTheme extends InheritedWidget {
  final CapioThemeData data;

  const CapioTheme({super.key, required this.data, required super.child});

  static CapioThemeData of(BuildContext context) {
    final CapioTheme? theme = context
        .dependOnInheritedWidgetOfExactType<CapioTheme>();
    return theme?.data ?? CapioThemeData.light();
  }

  @override
  bool updateShouldNotify(CapioTheme oldWidget) => data != oldWidget.data;
}

extension CapioThemeContext on BuildContext {
  CapioThemeData get capioTheme => CapioTheme.of(this);
  CapioTypographyData get capioTypography => CapioTypography.of(this);
}
