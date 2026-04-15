import 'package:capio_ui/src/theme/capio_theme.dart';
import 'package:flutter/widgets.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../theme/capio_typography.dart';
import '../base/capio_interactive.dart';

class CapioProgressStep {
  final String label;
  final String? description;

  const CapioProgressStep({required this.label, this.description});
}

class CapioProgressSteps extends StatelessWidget {
  final List<CapioProgressStep> steps;
  final int currentStep;
  final ValueChanged<int>? onStepTapped;

  const CapioProgressSteps({
    super.key,
    required this.steps,
    required this.currentStep,
    this.onStepTapped,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(steps.length * 2 - 1, (index) {
        if (index.isOdd) {
          final isCompleted = index ~/ 2 < currentStep;
          return Expanded(
            child: Container(
              margin: const EdgeInsets.only(top: 12),
              height: 2,
              color: isCompleted ? theme.primary : theme.border,
            ),
          );
        }

        final stepIndex = index ~/ 2;
        final step = steps[stepIndex];
        final isCompleted = stepIndex < currentStep;
        final isCurrent = stepIndex == currentStep;

        // Colors
        final Color circleColor;
        final Color iconColor;
        final Border? circleBorder;

        if (isCompleted) {
          circleColor = theme.primary;
          iconColor = theme.primaryForeground;
          circleBorder = null;
        } else if (isCurrent) {
          circleColor = theme.background;
          iconColor = theme.primary;
          circleBorder = Border.all(color: theme.primary, width: 2);
        } else {
          circleColor = theme.background;
          iconColor = theme.mutedForeground;
          circleBorder = Border.all(color: theme.border, width: 2);
        }

        final Widget stepWidget = Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: circleColor,
                shape: BoxShape.circle,
                border: circleBorder,
              ),
              alignment: Alignment.center,
              child: isCompleted
                  ? IconTheme(
                      data: IconThemeData(color: iconColor, size: 14),
                      child: HugeIcon(
                        icon: HugeIcons.strokeRoundedCheckmarkCircle01,
                        color: Color(0xFF000000),
                      ),
                    )
                  : Text(
                      '${stepIndex + 1}',
                      style: CapioTypography.labelSmall.copyWith(
                        color: iconColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
            const SizedBox(height: 8),
            Text(
              step.label,
              style: CapioTypography.labelLarge.copyWith(
                color: isCurrent ? theme.foreground : theme.mutedForeground,
                fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            if (step.description != null) ...[
              const SizedBox(height: 2),
              Text(
                step.description!,
                style: CapioTypography.bodySmall.copyWith(
                  color: theme.mutedForeground,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        );

        if (onStepTapped != null) {
          return CapioInteractive(
            onTap: () => onStepTapped!(stepIndex),
            child: stepWidget,
          );
        }

        return stepWidget;
      }),
    );
  }
}
