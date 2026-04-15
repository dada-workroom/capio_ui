import 'package:capio_ui/capio_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

enum CapioDayStatus { none, marked, partial, active }

class CapioCalendar extends StatefulWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<DateTime>? onMonthChanged;
  final Map<DateTime, CapioDayStatus>? statusMap;
  final Widget? searchBar;
  final Widget? headerTrailing;

  const CapioCalendar({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
    this.onMonthChanged,
    this.statusMap,
    this.searchBar,
    this.headerTrailing,
  });

  @override
  State<CapioCalendar> createState() => _CapioCalendarState();
}

class _CapioCalendarState extends State<CapioCalendar> {
  late DateTime _focusedMonth;
  late final PageController _pageController;
  final DateTime _baseDate = DateTime(2000, 1);

  @override
  void initState() {
    super.initState();
    _focusedMonth = DateTime(
      widget.selectedDate.year,
      widget.selectedDate.month,
    );
    final initialPage = _monthToPage(_focusedMonth);
    _pageController = PageController(initialPage: initialPage);
  }

  int _monthToPage(DateTime month) {
    return (month.year - _baseDate.year) * 12 + (month.month - _baseDate.month);
  }

  DateTime _pageToMonth(int page) {
    return DateTime(_baseDate.year, _baseDate.month + page);
  }

  void _goToToday() {
    CapioFeedback.medium();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    widget.onDateSelected(today);

    final targetPage = _monthToPage(DateTime(now.year, now.month));
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        targetPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final typography = context.capioTypography;
    final monthName = DateFormat(
      'MMMM yyyy',
    ).format(_focusedMonth).toUpperCase();

    return Column(
      children: [
        if (widget.searchBar != null) widget.searchBar!,

        // Month Navigation Header
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  monthName,
                  style: typography.sectionTitle.copyWith(
                    color: theme.foreground,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              Row(
                children: [
                  CapioInteractive(
                    onTap: _goToToday,
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        "•",
                        style: TextStyle(fontSize: 24, height: 1),
                      ),
                    ),
                  ),
                  CapioInteractive(
                    onTap: () {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        "‹",
                        style: TextStyle(fontSize: 24, height: 1),
                      ),
                    ),
                  ),
                  CapioInteractive(
                    onTap: () {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        "›",
                        style: TextStyle(fontSize: 24, height: 1),
                      ),
                    ),
                  ),
                  if (widget.headerTrailing != null) widget.headerTrailing!,
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Weekday Labels
        _WeekdayRow(theme: theme, typography: typography),
        // Month Grid View
        SizedBox(
          height: 320,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (page) {
              final newMonth = _pageToMonth(page);
              setState(() => _focusedMonth = newMonth);
              widget.onMonthChanged?.call(newMonth);
            },
            itemBuilder: (context, page) {
              final month = _pageToMonth(page);
              return _MonthGrid(
                month: month,
                selectedDate: widget.selectedDate,
                onDateSelected: widget.onDateSelected,
                statusMap: widget.statusMap,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _WeekdayRow extends StatelessWidget {
  final CapioThemeData theme;
  final CapioTypographyData typography;

  const _WeekdayRow({required this.theme, required this.typography});

  @override
  Widget build(BuildContext context) {
    // Standard weekdays from intl
    final days = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: days
            .map(
              (day) => Expanded(
                child: Center(
                  child: Text(
                    day,
                    style: typography.sectionTitle.copyWith(
                      color: theme.mutedForeground,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _MonthGrid extends StatelessWidget {
  final DateTime month;
  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;
  final Map<DateTime, CapioDayStatus>? statusMap;

  const _MonthGrid({
    required this.month,
    required this.selectedDate,
    required this.onDateSelected,
    this.statusMap,
  });

  @override
  Widget build(BuildContext context) {
    final firstDayOfMonth = DateTime(month.year, month.month, 1);
    final lastDayOfMonth = DateTime(month.year, month.month + 1, 0);
    // Adjust for Monday-start if needed, but here we stay simple with Sunday=0
    final firstWeekday = firstDayOfMonth.weekday % 7;
    final daysInMonth = lastDayOfMonth.day;

    final List<Widget> dayWidgets = [];

    for (int i = 0; i < firstWeekday; i++) {
      dayWidgets.add(const SizedBox.shrink());
    }

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    for (int d = 1; d <= daysInMonth; d++) {
      final date = DateTime(month.year, month.month, d);
      final isSelected =
          date.year == selectedDate.year &&
          date.month == selectedDate.month &&
          date.day == selectedDate.day;

      final isToday = date == today;

      final normalizedDate = DateTime(date.year, date.month, date.day);
      final status = statusMap?[normalizedDate] ?? CapioDayStatus.none;

      dayWidgets.add(
        _DayCell(
          date: date,
          isSelected: isSelected,
          isToday: isToday,
          status: status,
          onTap: () => onDateSelected(date),
        ),
      );
    }

    return GridView.count(
      crossAxisCount: 7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
      children: dayWidgets,
    );
  }
}

class _DayCell extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final bool isToday;
  final CapioDayStatus status;
  final VoidCallback onTap;

  const _DayCell({
    required this.date,
    required this.isSelected,
    required this.isToday,
    required this.status,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final typography = context.capioTypography;

    Color? dotColor;
    final isDark = theme.isDark;

    switch (status) {
      case CapioDayStatus.active:
        dotColor = theme.destructive;
        break;
      case CapioDayStatus.marked:
        dotColor = isDark ? const Color(0xFF22C55E) : const Color(0xFF16A34A);
        break;
      case CapioDayStatus.partial:
        dotColor = isDark ? const Color(0xFFEAB308) : const Color(0xFFCA8A04);
        break;
      case CapioDayStatus.none:
        dotColor = null;
        break;
    }

    return CapioInteractive(
      onTap: onTap,
      pressedScale: 0.95,
      child: AnimatedScale(
        scale: isSelected ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutBack,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? theme.foreground : null,
            borderRadius: BorderRadius.circular(8),
            border: isToday && !isSelected
                ? Border.all(
                    color: theme.foreground.withValues(alpha: 0.5),
                    width: 1.5,
                  )
                : null,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (isToday && !isSelected)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: theme.foreground.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              Text(
                '${date.day}',
                style: typography.bodySmall.copyWith(
                  color: isSelected ? theme.background : theme.foreground,
                  fontWeight: isSelected || isToday
                      ? FontWeight.w700
                      : FontWeight.w400,
                ),
              ),
              if (dotColor != null)
                Positioned(
                  bottom: 4,
                  child: Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: dotColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
