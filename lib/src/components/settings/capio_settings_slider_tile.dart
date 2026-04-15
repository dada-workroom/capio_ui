import 'package:flutter/widgets.dart';

import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';
import '../base/capio_slider.dart';

class CapioSettingsSliderTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double>? onChanged;
  final bool disabled;

  const CapioSettingsSliderTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    required this.value,
    this.min = 0.0,
    this.max = 1.0,
    this.onChanged,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              if (leading != null) ...[
                IconTheme(
                  data: IconThemeData(
                    color: disabled ? theme.mutedForeground : theme.foreground,
                    size: 20,
                  ),
                  child: leading!,
                ),
                const SizedBox(width: 16.0),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: CapioTypography.body.copyWith(
                        color: disabled
                            ? theme.mutedForeground
                            : theme.foreground,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2.0),
                      Text(
                        subtitle!,
                        style: CapioTypography.bodySmall.copyWith(
                          color: theme.mutedForeground,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          Opacity(
            opacity: disabled ? 0.6 : 1.0,
            child: CapioSlider(
              value: value,
              min: min,
              max: max,
              onChanged: (val) {
                if (!disabled && onChanged != null) {
                  onChanged!(val);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
