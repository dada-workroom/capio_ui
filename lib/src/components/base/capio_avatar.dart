import 'package:capio_ui/src/theme/capio_theme.dart';
import 'package:flutter/widgets.dart';

import '../../theme/capio_typography.dart';

class CapioAvatar extends StatelessWidget {
  final String? initials;
  final ImageProvider? image;
  final double size;
  final Color? backgroundColor;

  const CapioAvatar({
    super.key,
    this.initials,
    this.image,
    this.size = 40.0,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final bg = backgroundColor ?? theme.secondary;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bg,
        image: image != null
            ? DecorationImage(image: image!, fit: BoxFit.cover)
            : null,
      ),
      alignment: Alignment.center,
      child: image == null && initials != null
          ? Text(
              initials!,
              style: CapioTypography.labelLarge.copyWith(
                color: theme.secondaryForeground,
                fontSize: size * 0.4,
              ),
            )
          : null,
    );
  }
}
