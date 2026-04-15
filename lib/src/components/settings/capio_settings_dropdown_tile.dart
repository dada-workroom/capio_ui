import 'package:flutter/widgets.dart';

import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';
import 'capio_settings_tile.dart';

class CapioSettingsDropdownTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final String selectedValue;
  final VoidCallback? onTap;
  final bool disabled;

  const CapioSettingsDropdownTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    required this.selectedValue,
    this.onTap,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return CapioSettingsTile(
      title: title,
      subtitle: subtitle,
      leading: leading,
      disabled: disabled || onTap == null,
      onTap: onTap,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            selectedValue,
            style: CapioTypography.body.copyWith(
              color: theme.mutedForeground,
            ),
          ),
          const SizedBox(width: 8.0),
          // We use a simple chevron icon since we don't have LucideIcons imported directly here yet
          Icon(
            const IconData(
              0xe5cc,
              fontFamily: 'MaterialIcons',
            ), // chevron_right equivalent
            size: 20,
            color: theme.mutedForeground,
          ),
        ],
      ),
    );
  }
}
