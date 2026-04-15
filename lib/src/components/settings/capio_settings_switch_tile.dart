import 'package:flutter/widgets.dart';

import '../base/capio_toggle.dart';
import 'capio_settings_tile.dart';

class CapioSettingsSwitchTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool disabled;

  const CapioSettingsSwitchTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    required this.value,
    this.onChanged,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return CapioSettingsTile(
      title: title,
      subtitle: subtitle,
      leading: leading,
      disabled: disabled || onChanged == null,
      onTap: (disabled || onChanged == null) ? null : () => onChanged!(!value),
      trailing: CapioToggle(
        value: value,
        onChanged: disabled ? null : onChanged,
      ),
    );
  }
}
