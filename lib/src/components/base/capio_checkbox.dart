import 'package:capio_ui/src/utils/capio_feedback.dart';
import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';
import 'capio_interactive.dart';

class CapioCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;

  const CapioCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final bool isDisabled = onChanged == null;

    final Widget checkbox = CapioInteractive(
      disabled: isDisabled,
      focusBorderRadius: CapioBorderRadius.sm,
      onTap: () {
        if (!isDisabled) {
          CapioFeedback.light();
          onChanged!(!value);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 20.0,
        height: 20.0,
        decoration: BoxDecoration(
          borderRadius: CapioBorderRadius.sm,
          color: value ? theme.primary : theme.background,
          border: Border.all(
            color: value ? theme.primary : theme.input,
            width: value ? 0.0 : 1.5,
          ),
        ),
        alignment: Alignment.center,
        child: value
            ? Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: theme.primaryForeground,
                  shape: BoxShape.circle,
                ),
              )
            : null,
      ),
    );

    if (label != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          checkbox,
          const SizedBox(width: 8.0),
          Text(
            label!,
            style: CapioTypography.label.copyWith(color: theme.foreground),
          ),
        ],
      );
    }

    return checkbox;
  }
}
