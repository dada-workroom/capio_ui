import 'package:capio_ui/capio_ui.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class CalendarDemoApp extends StatefulWidget {
  const CalendarDemoApp({super.key});

  @override
  State<CalendarDemoApp> createState() => _CalendarDemoAppState();
}

class _CalendarDemoAppState extends State<CalendarDemoApp> {
  DateTime _selectedDate = DateTime.now();
  int _viewModeIndex = 0; // 0 for Month, 1 for Week/Day
  bool _isBottomSheetOpen = false;

  late final TextEditingController _inputController;
  late final FocusNode _inputFocusNode;

  final Map<DateTime, List<String>> _mockEvents = {};

  @override
  void initState() {
    super.initState();
    _inputController = TextEditingController();
    _inputFocusNode = FocusNode();

    // Add some initial mock events
    final today = DateTime.now();
    final normalizedToday = DateTime(today.year, today.month, today.day);
    _mockEvents[normalizedToday] = [
      'Design review',
      'Team lunch',
      'Write CapioUI docs',
    ];

    final tomorrow = normalizedToday.add(const Duration(days: 1));
    _mockEvents[tomorrow] = ['Client meeting', 'Grocery shopping'];
  }

  @override
  void dispose() {
    _inputController.dispose();
    _inputFocusNode.dispose();
    super.dispose();
  }

  Map<DateTime, CapioDayStatus> _buildStatusMap() {
    final statusMap = <DateTime, CapioDayStatus>{};
    for (final entry in _mockEvents.entries) {
      if (entry.value.isNotEmpty) {
        statusMap[entry.key] =
            CapioDayStatus.active; // Red dot for days with events
      }
    }
    return statusMap;
  }

  void _openEventCreationSheet() async {
    setState(() {
      _isBottomSheetOpen = true;
    });

    await CapioPageableBottomSheet.show(
      context: context,
      currentPageKey: 'event_creation',
      child: _EventCreationSheet(
        selectedDate: _selectedDate,
        inputController: _inputController,
        inputFocusNode: _inputFocusNode,
        onEventAdded: (eventTitle) {
          setState(() {
            final normalizedDate = DateTime(
              _selectedDate.year,
              _selectedDate.month,
              _selectedDate.day,
            );
            _mockEvents.putIfAbsent(normalizedDate, () => []).add(eventTitle);
          });
          Navigator.of(context).pop();
        },
      ),
    );

    if (mounted) {
      setState(() {
        _isBottomSheetOpen = false;
        _inputController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final normalizedSelected = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
    );
    final events = _mockEvents[normalizedSelected] ?? [];

    return Scaffold(
      backgroundColor:
          Colors.black, // Dark background outside the scaled container
      body: SafeArea(
        bottom: false,
        child: AnimatedScale(
          scale: _isBottomSheetOpen ? 0.93 : 1.0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOutCirc,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutBack,
            decoration: BoxDecoration(
              color: theme.background,
              borderRadius: BorderRadius.circular(_isBottomSheetOpen ? 24 : 0),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: theme.border)),
                  ),
                  child: Row(
                    children: [
                      CapioInteractive(
                        onTap: () => Navigator.of(context).pop(),
                        child: Padding(
                          padding: EdgeInsets.all(8.0),
                          child: HugeIcon(
                            icon: HugeIcons.strokeRoundedArrowLeft01,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Calendar',
                          style: CapioTypography.h4.copyWith(
                            color: theme.foreground,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 40), // Balance the back button
                    ],
                  ),
                ),

                // View Toggle
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CapioTabs(
                    tabs: const ['Month', 'Week / Day'],
                    initialIndex: _viewModeIndex,
                    onChanged: (index) {
                      setState(() {
                        _viewModeIndex = index;
                      });
                    },
                  ),
                ),

                // Calendar View
                if (_viewModeIndex == 0)
                  CapioCalendar(
                    selectedDate: _selectedDate,
                    onDateSelected: (date) {
                      setState(() {
                        _selectedDate = date;
                      });
                    },
                    statusMap: _buildStatusMap(),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: CapioDateStrip(
                      selectedDate: _selectedDate,
                      onDateSelected: (date) {
                        setState(() {
                          _selectedDate = date;
                        });
                      },
                      startDate: DateTime.now().subtract(
                        const Duration(days: 30),
                      ),
                    ),
                  ),

                const CapioDivider(),

                // Event List
                Expanded(
                  child: events.isEmpty
                      ? Center(
                          child: CapioEmptyState(
                            icon: HugeIcon(
                              icon: HugeIcons.strokeRoundedCalendar01,
                            ),
                            title: 'No Events',
                            description:
                                'You have no events scheduled for this day.',
                            action: CapioButton(
                              text: 'Create Event',
                              onPressed: _openEventCreationSheet,
                              variant: CapioButtonVariant.outline,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: events.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: CapioCard(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: theme.accent,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Text(
                                      events[index],
                                      style: CapioTypography.body.copyWith(
                                        color: theme.foreground,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: _isBottomSheetOpen
          ? null
          : FloatingActionButton(
              onPressed: _openEventCreationSheet,
              backgroundColor: theme.foreground,
              child: HugeIcon(icon: HugeIcons.strokeRoundedPlusSign),
            ),
    );
  }
}

class _EventCreationSheet extends StatefulWidget {
  final DateTime selectedDate;
  final TextEditingController inputController;
  final FocusNode inputFocusNode;
  final Function(String) onEventAdded;

  const _EventCreationSheet({
    required this.selectedDate,
    required this.inputController,
    required this.inputFocusNode,
    required this.onEventAdded,
  });

  @override
  State<_EventCreationSheet> createState() => _EventCreationSheetState();
}

class _EventCreationSheetState extends State<_EventCreationSheet> {
  @override
  void initState() {
    super.initState();
    // Auto focus the input when sheet opens
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) widget.inputFocusNode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    // Format date string beautifully
    final dateStr =
        '${widget.selectedDate.year}-${widget.selectedDate.month.toString().padLeft(2, '0')}-${widget.selectedDate.day.toString().padLeft(2, '0')}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        CapioBottomSheetHeader(
          title: 'New Event',
          trailing: Text(
            dateStr,
            style: CapioTypography.bodySmall.copyWith(
              color: theme.mutedForeground,
            ),
          ),
        ),
        const SizedBox(height: 16),

        CapioInputBar(
          controller: widget.inputController,
          focusNode: widget.inputFocusNode,
          hintText: 'e.g. Dinner with John at 7pm...',
          leading: HugeIcon(icon: HugeIcons.strokeRoundedPlusSign),
          onSubmitted: () {
            final text = widget.inputController.text.trim();
            if (text.isNotEmpty) {
              widget.onEventAdded(text);
            }
          },
        ),

        const SizedBox(height: 24),

        // Suggestion chips or options could go here
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            CapioTag(
              label: 'Meeting',
              onTap: () => widget.inputController.text = 'Meeting ',
            ),
            CapioTag(
              label: 'Call',
              onTap: () => widget.inputController.text = 'Call ',
            ),
            CapioTag(
              label: 'Lunch',
              onTap: () => widget.inputController.text = 'Lunch ',
            ),
          ],
        ),
      ],
    );
  }
}
