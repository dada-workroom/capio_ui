import 'package:capio_ui/src/theme/capio_theme.dart';
import 'package:flutter/widgets.dart';

import '../../theme/capio_typography.dart';
import '../base/capio_interactive.dart';

class CapioBreadcrumbItem {
  final String label;
  final VoidCallback? onTap;

  const CapioBreadcrumbItem({required this.label, this.onTap});
}

class CapioBreadcrumbs extends StatelessWidget {
  final List<CapioBreadcrumbItem> items;
  final Widget? separator;

  const CapioBreadcrumbs({super.key, required this.items, this.separator});

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final separatorWidget =
        separator ??
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            '/',
            style: CapioTypography.bodySmall.copyWith(
              color: theme.mutedForeground,
            ),
          ),
        );

    final List<Widget> children = [];
    for (int i = 0; i < items.length; i++) {
      final isLast = i == items.length - 1;
      final item = items[i];

      final text = Text(
        item.label,
        style: CapioTypography.labelLarge.copyWith(
          color: isLast ? theme.foreground : theme.mutedForeground,
          fontWeight: isLast ? FontWeight.w600 : FontWeight.w500,
        ),
      );

      if (item.onTap != null && !isLast) {
        children.add(CapioInteractive(onTap: item.onTap!, child: text));
      } else {
        children.add(text);
      }

      if (!isLast) {
        children.add(separatorWidget);
      }
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: children,
    );
  }
}
