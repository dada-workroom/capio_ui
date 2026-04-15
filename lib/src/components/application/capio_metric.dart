import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';
import '../base/capio_badge.dart';

class CapioMetric extends StatelessWidget {
  final String label;
  final String value;
  final String? trendValue;
  final bool? isPositiveTrend;
  final Widget? icon;

  const CapioMetric({
    super.key,
    required this.label,
    required this.value,
    this.trendValue,
    this.isPositiveTrend,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: theme.background,
        borderRadius: CapioBorderRadius.md,
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: CapioTypography.labelLarge.copyWith(
                    color: theme.mutedForeground,
                  ),
                ),
              ),
              if (icon != null)
                IconTheme(
                  data: IconThemeData(color: theme.mutedForeground, size: 20),
                  child: icon!,
                ),
            ],
          ),
          const SizedBox(height: 8.0),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: CapioTypography.h2.copyWith(color: theme.foreground),
              ),
              if (trendValue != null) ...[
                const SizedBox(width: 8.0),
                CapioBadge(
                  variant: isPositiveTrend == true
                      ? CapioBadgeVariant.defaultVariant
                      : (isPositiveTrend == false
                            ? CapioBadgeVariant.destructive
                            : CapioBadgeVariant.secondary),
                  child: Text(trendValue!),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
