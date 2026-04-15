import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import '../../theme/capio_theme.dart';
import '../base/capio_interactive.dart';

class CapioDateStrip extends StatefulWidget {
  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;
  final DateTime? startDate;

  const CapioDateStrip({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
    this.startDate,
  });

  @override
  State<CapioDateStrip> createState() => _CapioDateStripState();
}

class _CapioDateStripState extends State<CapioDateStrip> {
  late final ScrollController _scrollController;
  static const double _itemWidth = 60.0;
  late final DateTime _baseDate;

  @override
  void initState() {
    super.initState();
    _baseDate = widget.startDate ?? DateTime(2020, 1, 1);
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelected(animate: false));
  }

  @override
  void didUpdateWidget(CapioDateStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedDate != oldWidget.selectedDate) {
      _scrollToSelected();
    }
  }

  void _scrollToSelected({bool animate = false}) {
    if (!_scrollController.hasClients) return;

    final index = widget.selectedDate.difference(_baseDate).inDays;
    final screenWidth = MediaQuery.of(context).size.width;
    final offset = (index * _itemWidth) - (screenWidth / 2) + (_itemWidth / 2);

    if (animate) {
      _scrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _scrollController.jumpTo(offset);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final date = _baseDate.add(Duration(days: index));
          final isSelected =
              date.year == widget.selectedDate.year &&
              date.month == widget.selectedDate.month &&
              date.day == widget.selectedDate.day;

          final now = DateTime.now();
          final isToday =
              now.year == date.year && now.month == date.month && now.day == date.day;

          return _DateItem(
            date: date,
            isSelected: isSelected,
            isToday: isToday,
            onTap: () => widget.onDateSelected(date),
            width: _itemWidth,
          );
        },
      ),
    );
  }
}

class _DateItem extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final bool isToday;
  final VoidCallback onTap;
  final double width;

  const _DateItem({
    required this.date,
    required this.isSelected,
    required this.isToday,
    required this.onTap,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final typography = context.capioTypography;
    
    final dayLabel = DateFormat('E').format(date).toUpperCase();
    final dateLabel = DateFormat('d').format(date);

    return CapioInteractive(
      onTap: onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? theme.foreground : const Color(0x00000000),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              dayLabel,
              style: typography.sectionTitle.copyWith(
                color: isSelected ? theme.background : theme.mutedForeground,
                fontSize: 10,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              dateLabel,
              style: typography.headerMedium.copyWith(
                color: isSelected ? theme.background : theme.foreground,
                fontSize: 16,
              ),
            ),
            if (isToday && !isSelected) ...[
              const SizedBox(height: 4),
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.foreground,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
