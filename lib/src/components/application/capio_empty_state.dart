import 'package:flutter/widgets.dart';

import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';

class CapioEmptyState extends StatelessWidget {
  final Widget? icon;
  final String title;
  final String? description;
  final Widget? action;
  final EdgeInsetsGeometry padding;

  const CapioEmptyState({
    super.key,
    required this.title,
    this.icon,
    this.description,
    this.action,
    this.padding = const EdgeInsets.all(32.0),
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Container(
      width: double.infinity,
      padding: padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: theme.muted,
                shape: BoxShape.circle,
              ),
              child: IconTheme(
                data: IconThemeData(color: theme.mutedForeground, size: 28),
                child: icon!,
              ),
            ),
            const SizedBox(height: 16.0),
          ],
          Text(
            title,
            style: CapioTypography.h4.copyWith(color: theme.foreground),
            textAlign: TextAlign.center,
          ),
          if (description != null) ...[
            const SizedBox(height: 8.0),
            Text(
              description!,
              style: CapioTypography.body.copyWith(
                color: theme.mutedForeground,
              ),
              textAlign: TextAlign.center,
            ),
          ],
          if (action != null) ...[const SizedBox(height: 24.0), action!],
        ],
      ),
    );
  }
}
