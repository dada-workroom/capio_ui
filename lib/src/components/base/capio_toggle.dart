import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';
import '../../utils/capio_feedback.dart';
import 'capio_interactive.dart';

class CapioToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;

  const CapioToggle({
    super.key,
    required this.value,
    this.onChanged,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final bool isDisabled = onChanged == null;

    final Widget toggle = CapioInteractive(
      disabled: isDisabled,
      focusBorderRadius: CapioBorderRadius.full,
      onTap: () {
        if (!isDisabled) {
          CapioFeedback.light();
          onChanged!(!value);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 44.0,
        height: 24.0,
        padding: const EdgeInsets.symmetric(horizontal: 2.0),
        decoration: BoxDecoration(
          borderRadius: CapioBorderRadius.full,
          color: value ? theme.primary : theme.input,
        ),
        alignment: value ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: 20.0,
          height: 20.0,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: theme.background,
            boxShadow: [
              BoxShadow(
                color: const Color(0x1A000000), // black/10
                offset: const Offset(0, 1),
                blurRadius: 2,
              ),
            ],
          ),
        ),
      ),
    );

    if (label != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          toggle,
          const SizedBox(width: 8.0),
          Text(
            label!,
            style: CapioTypography.label.copyWith(color: theme.foreground),
          ),
        ],
      );
    }

    return toggle;
  }
}
