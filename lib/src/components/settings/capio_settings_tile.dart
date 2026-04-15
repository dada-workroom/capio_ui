import 'package:flutter/widgets.dart';

import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';
import '../base/capio_interactive.dart';

class CapioSettingsTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool disabled;

  const CapioSettingsTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    final Widget content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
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
                    color: disabled ? theme.mutedForeground : theme.foreground,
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
          if (trailing != null) ...[
            const SizedBox(width: 16.0),
            IconTheme(
              data: IconThemeData(
                color: disabled ? theme.mutedForeground : theme.mutedForeground,
                size: 20,
              ),
              child: trailing!,
            ),
          ],
        ],
      ),
    );

    if (onTap == null || disabled) {
      return Opacity(opacity: disabled ? 0.6 : 1.0, child: content);
    }

    return CapioInteractive(
      onTap: onTap,
      focusBorderRadius: BorderRadius.zero,
      child: content,
    );
  }
}
