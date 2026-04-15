import 'package:flutter/widgets.dart';

import '../../theme/capio_theme.dart';

class CapioDivider extends StatelessWidget {
  final Axis direction;
  final double thickness;
  final EdgeInsetsGeometry? margin;

  const CapioDivider({
    super.key,
    this.direction = Axis.horizontal,
    this.thickness = 1.0,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    final Widget line = Container(
      color: theme.border,
      width: direction == Axis.horizontal ? double.infinity : thickness,
      height: direction == Axis.vertical ? double.infinity : thickness,
    );

    if (margin != null) {
      return Padding(padding: margin!, child: line);
    }

    return line;
  }
}
