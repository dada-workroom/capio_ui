import 'package:capio_ui/capio_ui.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import 'calendar_demo_view.dart';
import 'shrinking_header_demo.dart';

class ApplicationComponentsView extends StatefulWidget {
  const ApplicationComponentsView({super.key});

  @override
  State<ApplicationComponentsView> createState() =>
      _ApplicationComponentsViewState();
}

class _ApplicationComponentsViewState extends State<ApplicationComponentsView> {
  int _page = 1;
  int _step = 1;
  DateTime _selectedDate = DateTime.now();
  late final TextEditingController _inputController;
  late final FocusNode _inputFocusNode;

  // Settings Demo State
  bool _settingsSwitchValue = true;
  bool _settingsCheckValue = false;
  double _settingsSliderValue = 0.5;

  @override
  void initState() {
    super.initState();
    _inputController = TextEditingController();
    _inputFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _inputController.dispose();
    _inputFocusNode.dispose();
    super.dispose();
  }

  void _showModal(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Modal',
      barrierColor: const Color(0x66000000),
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Align(
          alignment: Alignment.center,
          child: CapioModal(
            title: 'Delete Project',
            description:
                'Are you sure you want to delete this project? This action cannot be undone.',
            icon: CapioFeaturedIcon(
              icon: HugeIcon(icon: HugeIcons.strokeRoundedTransactionHistory),
              variant: CapioFeaturedIconVariant.destructive,
            ),
            onClose: () => Navigator.of(context).pop(),
            footer: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CapioButton(
                  text: 'Cancel',
                  variant: CapioButtonVariant.ghost,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const SizedBox(width: 12),
                CapioButton(
                  text: 'Delete',
                  variant: CapioButtonVariant.destructive,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            child: const Text(
              'Deleting will permanently erase all associated data.',
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Application Components', style: CapioTypography.h2),
        const SizedBox(height: 8),
        Text(
          'Complex layouts and composite widgets.',
          style: CapioTypography.body.copyWith(color: theme.mutedForeground),
        ),
        const SizedBox(height: 32),

        // Calendar Demo
        _SectionTitle('Calendar Demo App'),
        CapioCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Full Calendar Experience',
                style: CapioTypography.h4.copyWith(color: theme.foreground),
              ),
              const SizedBox(height: 8),
              Text(
                'A demo app combining CapioCalendar, CapioDateStrip, CapioInputBar, and interactive bottom sheets.',
                style: CapioTypography.body.copyWith(
                  color: theme.mutedForeground,
                ),
              ),
              const SizedBox(height: 16),
              CapioButton(
                text: 'Launch Calendar Demo',
                icon: HugeIcon(icon: HugeIcons.strokeRoundedCalendar01),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const CalendarDemoApp(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),

        // Tabs
        _SectionTitle('CapioTabs'),
        CapioTabs(
          tabs: const ['Overview', 'Insights', 'Settings'],
          initialIndex: 0,
          onChanged: (idx) {},
        ),
        const SizedBox(height: 32),

        // Banners
        _SectionTitle('CapioBanner'),
        CapioBanner(
          title: 'Welcome to Capio',
          icon: HugeIcon(icon: HugeIcons.strokeRoundedSparkles),
          child: CapioButton(
            text: 'Get Started',
            variant: CapioButtonVariant.outline,
            onPressed: () {},
          ),
          onDismiss: () {},
        ),
        const SizedBox(height: 32),

        // Toasts
        _SectionTitle('CapioToast'),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            CapioButton(
              text: 'Show Info Toast',
              onPressed: () => CapioToast.show(
                context,
                'Successfully updated settings.',
                icon: HugeIcon(icon: HugeIcons.strokeRoundedCheckList),
              ),
            ),
            CapioButton(
              text: 'Show Error Toast',
              variant: CapioButtonVariant.destructive,
              onPressed: () => CapioToast.show(
                context,
                'Failed to connect to the server.',
                type: CapioToastType.error,
                icon: HugeIcon(icon: HugeIcons.strokeRoundedAlert01),
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Calendars & Date Strip
        _SectionTitle('CapioCalendar & CapioDateStrip'),
        CapioDateStrip(
          selectedDate: _selectedDate,
          onDateSelected: (date) => setState(() => _selectedDate = date),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: theme.border),
            borderRadius: BorderRadius.circular(16),
          ),
          child: CapioCalendar(
            selectedDate: _selectedDate,
            onDateSelected: (date) => setState(() => _selectedDate = date),
            statusMap: {
              DateTime.now().subtract(const Duration(days: 1)):
                  CapioDayStatus.marked,
              DateTime.now().add(const Duration(days: 1)):
                  CapioDayStatus.partial,
              DateTime.now().add(const Duration(days: 3)):
                  CapioDayStatus.active,
            },
          ),
        ),
        const SizedBox(height: 32),

        // Input Bar
        _SectionTitle('CapioInputBar'),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.muted.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: CapioInputBar(
            controller: _inputController,
            focusNode: _inputFocusNode,
            hintText: 'Type a message here...',
            ghostText: 'Press enter to submit',
            showGhost: true,
            leading: HugeIcon(icon: HugeIcons.strokeRoundedPlusSign),
            trailing: CapioButton(
              text: 'Send',
              variant: CapioButtonVariant.primary,
              onPressed: () {},
            ),
            onSubmitted: () {
              CapioToast.show(context, 'Submitted: ${_inputController.text}');
              _inputController.clear();
            },
          ),
        ),
        const SizedBox(height: 32),

        // Cards
        _SectionTitle('CapioCard'),
        CapioCard(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Project Status', style: CapioTypography.h4),
              const SizedBox(height: 8),
              Text(
                'All systems are operational.',
                style: CapioTypography.bodySmall.copyWith(
                  color: theme.mutedForeground,
                ),
              ),
              const SizedBox(height: 16),
              const CapioDivider(),
              const SizedBox(height: 16),
              CapioButton(text: 'View Details', onPressed: () {}),
            ],
          ),
        ),
        const SizedBox(height: 32),

        // Alerts
        _SectionTitle('CapioAlert'),
        const CapioAlert(
          title: 'Update Available',
          description: 'A new version of Capio is available to download.',
          icon: HugeIcon(icon: HugeIcons.strokeRoundedInformationCircle),
        ),
        const SizedBox(height: 12),
        CapioAlert(
          title: 'Connection Failed',
          description: 'Could not sync with the cloud. Please try again.',
          icon: HugeIcon(icon: HugeIcons.strokeRoundedAlert01),
          variant: CapioAlertVariant.destructive,
        ),
        const SizedBox(height: 32),

        // Metrics
        _SectionTitle('CapioMetric'),
        Row(
          children: const [
            Expanded(
              child: CapioMetric(
                label: 'Total Views',
                value: '2.4M',
                trendValue: '+12%',
                isPositiveTrend: true,
                icon: HugeIcon(icon: HugeIcons.strokeRoundedEye),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: CapioMetric(
                label: 'Bounce Rate',
                value: '42%',
                trendValue: '-1.2%',
                isPositiveTrend: false,
                icon: HugeIcon(icon: HugeIcons.strokeRoundedActivity01),
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Breadcrumbs & Pagination
        _SectionTitle('Navigations'),
        CapioBreadcrumbs(
          items: [
            CapioBreadcrumbItem(label: 'Home', onTap: () {}),
            CapioBreadcrumbItem(label: 'Settings', onTap: () {}),
            const CapioBreadcrumbItem(label: 'Security'),
          ],
        ),
        const SizedBox(height: 16),
        CapioPagination(
          currentPage: _page,
          totalPages: 10,
          onPageChanged: (p) => setState(() => _page = p),
        ),
        const SizedBox(height: 32),

        // Progress Steps
        _SectionTitle('CapioProgressSteps'),
        CapioProgressSteps(
          currentStep: _step,
          onStepTapped: (s) => setState(() => _step = s),
          steps: const [
            CapioProgressStep(label: 'Cart', description: 'Review items'),
            CapioProgressStep(label: 'Address', description: 'Shipping config'),
            CapioProgressStep(label: 'Payment', description: 'Credit details'),
          ],
        ),
        const SizedBox(height: 32),

        // Code Snippet
        _SectionTitle('CapioCodeSnippet'),
        CapioCodeSnippet(
          language: 'dart',
          code: '''void main() {
  print('Hello, Capio UI!');
}''',
          onCopy: () {},
        ),
        const SizedBox(height: 32),

        // Chat Bubble
        _SectionTitle('CapioChatBubble'),
        const CapioChatBubble(
          message: 'Hey, did you see the new design system update?',
          timestamp: '10:02 AM',
          avatar: CapioAvatar(initials: 'JD'),
        ),
        const CapioChatBubble(
          message: 'Yes! The new application components look amazing.',
          timestamp: '10:05 AM',
          isMe: true,
        ),
        const SizedBox(height: 32),

        // Empty State
        _SectionTitle('CapioEmptyState & Uploaders'),
        CapioEmptyState(
          title: 'No Documents Found',
          description: 'Try adjusting your filters or create a new document.',
          icon: HugeIcon(icon: HugeIcons.strokeRoundedFileNotFound),
          action: CapioButton(text: 'Create Document', onPressed: () {}),
        ),
        const SizedBox(height: 16),
        CapioFileUploader(
          title: 'Click or Drag to Upload',
          description: 'Support for JPG, PNG, up to 10MB',
          icon: HugeIcon(icon: HugeIcons.strokeRoundedCloudUpload),
          onTap: () {},
        ),
        const SizedBox(height: 32),

        // Modals
        _SectionTitle('CapioModal (Overlay) & Bottom Sheet'),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            CapioButton(
              text: 'Show Modal Dialog',
              onPressed: () => _showModal(context),
            ),
            CapioButton(
              text: 'Show Bottom Sheet',
              variant: CapioButtonVariant.outline,
              onPressed: () {
                CapioPageableBottomSheet.show(
                  context: context,
                  currentPageKey: 'demo_sheet',
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CapioBottomSheetHeader(title: 'Demo Settings'),
                      CapioBottomSheetActionItem(
                        icon: HugeIcon(icon: HugeIcons.strokeRoundedUser),
                        label: 'Profile',
                        subtitle: 'Manage your account',
                        onTap: () {},
                      ),
                      const CapioBottomSheetDivider(),
                      CapioBottomSheetSwitchItem(
                        icon: HugeIcon(icon: HugeIcons.strokeRoundedMoon),
                        label: 'Dark Mode',
                        value: true,
                        onChanged: (val) {},
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Settings UI
        _SectionTitle('Settings UI'),
        Container(
          decoration: BoxDecoration(
            color: theme.muted.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.border),
          ),
          child: Column(
            children: [
              CapioSettingsSection(
                title: 'General',
                children: [
                  CapioSettingsTile(
                    title: 'Profile',
                    subtitle: 'Manage your account',
                    leading: HugeIcon(icon: HugeIcons.strokeRoundedUser),
                    onTap: () {
                      CapioToast.show(context, 'Profile tapped');
                    },
                  ),
                  const CapioDivider(),
                  CapioSettingsDropdownTile(
                    title: 'Language',
                    selectedValue: 'English',
                    leading: HugeIcon(
                      icon: HugeIcons.strokeRoundedLanguageCircle,
                    ),
                    onTap: () {
                      CapioToast.show(context, 'Language tapped');
                    },
                  ),
                ],
              ),
              const CapioDivider(),
              CapioSettingsSection(
                title: 'Preferences',
                children: [
                  CapioSettingsSwitchTile(
                    title: 'Dark Mode',
                    leading: HugeIcon(icon: HugeIcons.strokeRoundedMoon),
                    value: _settingsSwitchValue,
                    onChanged: (val) =>
                        setState(() => _settingsSwitchValue = val),
                  ),
                  const CapioDivider(),
                  CapioSettingsCheckTile(
                    title: 'Developer Mode',
                    leading: HugeIcon(icon: HugeIcons.strokeRoundedCode),
                    value: _settingsCheckValue,
                    onChanged: (val) =>
                        setState(() => _settingsCheckValue = val),
                  ),
                  const CapioDivider(),
                  CapioSettingsSliderTile(
                    title: 'Volume',
                    subtitle: 'Adjust the media volume',
                    leading: HugeIcon(icon: HugeIcons.strokeRoundedVolumeHigh),
                    value: _settingsSliderValue,
                    onChanged: (val) =>
                        setState(() => _settingsSliderValue = val),
                  ),
                  const CapioDivider(),
                  CapioSettingsTile(
                    title: 'Disabled Option',
                    subtitle: 'This option is currently unavailable',
                    leading: HugeIcon(icon: HugeIcons.strokeRoundedLock),
                    disabled: true,
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),

        // Slivers / AppBars
        _SectionTitle('CapioShrinkingHeader'),
        CapioButton(
          text: 'Open Shrinking Header Demo',
          onPressed: () {
            Navigator.of(context).push(
              PageRouteBuilder(
                pageBuilder: (context, _, _) => const ShrinkingHeaderDemoView(),
                transitionsBuilder: (context, animation, _, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
              ),
            );
          },
        ),
        const SizedBox(height: 80),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: CapioTypography.h4.copyWith(
          color: context.capioTheme.foreground,
        ),
      ),
    );
  }
}
