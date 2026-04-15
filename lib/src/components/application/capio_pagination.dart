import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_colors.dart';
import '../../theme/capio_theme_data.dart';
import '../../theme/capio_typography.dart';
import '../base/capio_interactive.dart';

class CapioPagination extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final ValueChanged<int> onPageChanged;

  const CapioPagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  });

  Widget _buildPageButton(
    BuildContext context,
    int page,
    CapioThemeData theme,
  ) {
    final isSelected = page == currentPage;

    return CapioInteractive(
      onTap: () {
        if (!isSelected) onPageChanged(page);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 32,
        height: 32,
        margin: const EdgeInsets.symmetric(horizontal: 2.0),
        decoration: BoxDecoration(
          color: isSelected ? theme.primary : CapioColors.transparent,
          borderRadius: CapioBorderRadius.sm,
          border: isSelected ? null : Border.all(color: theme.border),
        ),
        alignment: Alignment.center,
        child: Text(
          '$page',
          style: CapioTypography.labelLarge.copyWith(
            color: isSelected ? theme.primaryForeground : theme.foreground,
          ),
        ),
      ),
    );
  }

  Widget _buildEllipsis(CapioThemeData theme) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      child: Text(
        '...',
        style: CapioTypography.labelLarge.copyWith(
          color: theme.mutedForeground,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    final List<Widget> items = [];

    // Always show first page
    if (totalPages > 0) {
      items.add(_buildPageButton(context, 1, theme));
    }

    if (currentPage > 3) {
      items.add(_buildEllipsis(theme));
    }

    final startMenuPage = (currentPage > 2) ? currentPage - 1 : 2;
    final endMenuPage = (currentPage < totalPages - 1)
        ? currentPage + 1
        : totalPages - 1;

    for (int i = startMenuPage; i <= endMenuPage; i++) {
      if (i > 1 && i < totalPages) {
        items.add(_buildPageButton(context, i, theme));
      }
    }

    if (currentPage < totalPages - 2) {
      items.add(_buildEllipsis(theme));
    }

    // Always show last page
    if (totalPages > 1) {
      items.add(_buildPageButton(context, totalPages, theme));
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: items,
    );
  }
}
