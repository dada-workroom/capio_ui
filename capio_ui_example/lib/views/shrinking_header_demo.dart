import 'package:capio_ui/capio_ui.dart';
import 'package:flutter/widgets.dart';

class ShrinkingHeaderDemoView extends StatelessWidget {
  const ShrinkingHeaderDemoView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final typography = context.capioTypography;

    return Container(
      color: theme.background,
      child: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: CapioShrinkingHeader(
              topPadding: MediaQuery.of(context).padding.top,
              title: Text('My Projects', style: typography.h2),
              subtitle: Text(
                '4 Active Projects',
                style: typography.body.copyWith(color: theme.mutedForeground),
              ),
              trailing: CapioButton(
                text: 'Back',
                variant: CapioButtonVariant.outline,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: CapioCard(
                      padding: const EdgeInsets.all(16),
                      child: Text('Scrollable Content \$index', style: typography.body),
                    ),
                  );
                },
                childCount: 30,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
