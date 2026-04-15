import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';
import '../base/capio_interactive.dart';

class CapioFileUploader extends StatelessWidget {
  final String title;
  final String? description;
  final Widget? icon;
  final VoidCallback onTap;

  const CapioFileUploader({
    super.key,
    required this.title,
    this.description,
    this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return CapioInteractive(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32.0),
        decoration: BoxDecoration(
          color: theme.muted.withValues(alpha: 0.2),
          borderRadius: CapioBorderRadius.lg,
          border: Border.all(
            color: theme.border,
            width: 1,
            // Normally dashed border here, but using solid for simplicity as flutter painting doesn't support dashed borders out of box simply without custom painter.
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: theme.muted,
                  shape: BoxShape.circle,
                ),
                child: IconTheme(
                  data: IconThemeData(color: theme.foreground, size: 24),
                  child: icon!,
                ),
              ),
              const SizedBox(height: 16.0),
            ],
            Text(
              title,
              style: CapioTypography.labelLarge.copyWith(
                color: theme.foreground,
              ),
              textAlign: TextAlign.center,
            ),
            if (description != null) ...[
              const SizedBox(height: 4.0),
              Text(
                description!,
                style: CapioTypography.bodySmall.copyWith(
                  color: theme.mutedForeground,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
