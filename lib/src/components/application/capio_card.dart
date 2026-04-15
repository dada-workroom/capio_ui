import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_shadows.dart';
import '../../theme/capio_theme.dart';

class CapioCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool border;
  final bool shadow;
  final Color? color;

  const CapioCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16.0),
    this.border = true,
    this.shadow = true,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? theme.background,
        borderRadius: CapioBorderRadius.lg,
        border: border ? Border.all(color: theme.border) : null,
        boxShadow: shadow ? CapioShadows.sm : null,
      ),
      child: child,
    );
  }
}
