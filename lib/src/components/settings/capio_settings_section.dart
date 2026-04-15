import 'package:flutter/widgets.dart';

import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';

class CapioSettingsSection extends StatelessWidget {
  final String? title;
  final List<Widget> children;

  const CapioSettingsSection({super.key, this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null) ...[
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Text(
              title!,
              style: CapioTypography.sectionTitle.copyWith(
                color: theme.mutedForeground,
              ),
            ),
          ),
        ],
        ...children,
      ],
    );
  }
}
