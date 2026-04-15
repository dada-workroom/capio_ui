import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';
import '../base/capio_interactive.dart';

class CapioCodeSnippet extends StatelessWidget {
  final String code;
  final String? language;
  final VoidCallback? onCopy;

  const CapioCodeSnippet({
    super.key,
    required this.code,
    this.language,
    this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Container(
      decoration: BoxDecoration(
        color: theme.muted.withValues(alpha: 0.5),
        borderRadius: CapioBorderRadius.md,
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: theme.border)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  language ?? 'Code',
                  style: CapioTypography.labelSmall.copyWith(
                    color: theme.mutedForeground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (onCopy != null)
                  CapioInteractive(
                    onTap: onCopy!,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: IconTheme(
                        data: IconThemeData(
                          color: theme.mutedForeground,
                          size: 14,
                        ),
                        child: const Text(
                          '📋',
                          style: TextStyle(fontSize: 14),
                        ), // Copy icon placeholder
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // Code Body
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                code,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 13,
                  height: 1.5,
                ).copyWith(color: theme.foreground), // Use monospace font
              ),
            ),
          ),
        ],
      ),
    );
  }
}
