import 'package:capio_ui/src/theme/capio_theme.dart';
import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import 'capio_button.dart';

class CapioButtonGroup extends StatelessWidget {
  final List<CapioButton> buttons;
  final Axis direction;

  const CapioButtonGroup({
    super.key,
    required this.buttons,
    this.direction = Axis.horizontal,
  });

  @override
  Widget build(BuildContext context) {
    if (buttons.isEmpty) return const SizedBox.shrink();

    final theme = context.capioTheme;

    return Container(
      decoration: BoxDecoration(
        color: theme.muted,
        borderRadius: CapioBorderRadius.md,
        border: Border.all(color: theme.border),
      ),
      child: direction == Axis.horizontal
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < buttons.length; i++) ...[
                  buttons[i],
                  if (i < buttons.length - 1)
                    Container(width: 1, height: 20, color: theme.border),
                ],
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < buttons.length; i++) ...[
                  buttons[i],
                  if (i < buttons.length - 1)
                    Container(
                      height: 1,
                      width: double.infinity,
                      color: theme.border,
                    ),
                ],
              ],
            ),
    );
  }
}
