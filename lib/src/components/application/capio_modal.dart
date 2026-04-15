import 'package:flutter/widgets.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_shadows.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';
import '../base/capio_interactive.dart';

class CapioModal extends StatelessWidget {
  final Widget child;
  final String? title;
  final String? description;
  final Widget? icon;
  final Widget? footer;
  final VoidCallback? onClose;
  final double maxWidth;

  const CapioModal({
    super.key,
    required this.child,
    this.title,
    this.description,
    this.icon,
    this.footer,
    this.onClose,
    this.maxWidth = 400,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Container(
          decoration: BoxDecoration(
            color: theme.background,
            borderRadius: CapioBorderRadius.lg,
            border: Border.all(color: theme.border),
            boxShadow: CapioShadows.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              if (title != null || icon != null || onClose != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (icon != null) ...[
                        IconTheme(
                          data: IconThemeData(
                            color: theme.foreground,
                            size: 24,
                          ),
                          child: icon!,
                        ),
                        const SizedBox(width: 16),
                      ],
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (title != null)
                              Text(
                                title!,
                                style: CapioTypography.h4.copyWith(
                                  color: theme.foreground,
                                ),
                              ),
                            if (description != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                description!,
                                style: CapioTypography.bodySmall.copyWith(
                                  color: theme.mutedForeground,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (onClose != null) ...[
                        const SizedBox(width: 16),
                        CapioInteractive(
                          onTap: onClose!,
                          semanticLabel: 'Close modal',
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: IconTheme(
                              data: IconThemeData(
                                color: theme.mutedForeground,
                                size: 20,
                              ),
                              child: HugeIcon(
                                icon: HugeIcons.strokeRoundedHome01,
                                color: Color(0xFF000000),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              // Body
              Padding(padding: const EdgeInsets.all(24.0), child: child),
              // Footer
              if (footer != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 16.0,
                  ),
                  decoration: BoxDecoration(
                    color: theme.muted.withValues(alpha: 0.5),
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(12), // Match lg - border
                    ),
                    border: Border(top: BorderSide(color: theme.border)),
                  ),
                  child: footer!,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
