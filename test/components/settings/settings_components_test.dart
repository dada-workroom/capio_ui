import 'package:capio_ui/capio_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildTestApp(Widget child) {
    return MaterialApp(
      home: CapioTheme(
        data: CapioThemeData.light(),
        child: Scaffold(body: child),
      ),
    );
  }

  group('CapioSettings Widgets', () {
    testWidgets('CapioSettingsSection renders title and children', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          const CapioSettingsSection(
            title: 'General',
            children: [Text('Child 1'), Text('Child 2')],
          ),
        ),
      );

      expect(find.text('General'), findsOneWidget);
      expect(find.text('Child 1'), findsOneWidget);
      expect(find.text('Child 2'), findsOneWidget);
    });

    testWidgets('CapioSettingsTile renders correctly and handles tap', (
      WidgetTester tester,
    ) async {
      bool tapped = false;

      await tester.pumpWidget(
        buildTestApp(
          CapioSettingsTile(
            title: 'Account',
            subtitle: 'Manage account settings',
            leading: const Icon(Icons.person),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              tapped = true;
            },
          ),
        ),
      );

      expect(find.text('Account'), findsOneWidget);
      expect(find.text('Manage account settings'), findsOneWidget);
      expect(find.byType(Icon), findsNWidgets(2)); // leading and trailing

      await tester.tap(find.text('Account'));
      await tester.pumpAndSettle();

      expect(tapped, isTrue);
    });

    testWidgets('CapioSettingsSwitchTile renders and updates value', (
      WidgetTester tester,
    ) async {
      bool value = false;

      await tester.pumpWidget(
        buildTestApp(
          StatefulBuilder(
            builder: (context, setState) {
              return CapioSettingsSwitchTile(
                title: 'Notifications',
                value: value,
                onChanged: (newValue) {
                  setState(() {
                    value = newValue;
                  });
                },
              );
            },
          ),
        ),
      );

      expect(find.text('Notifications'), findsOneWidget);
      expect(find.byType(CapioToggle), findsOneWidget);

      await tester.tap(find.byType(CapioSettingsSwitchTile));
      await tester.pumpAndSettle();

      expect(value, isTrue);
    });

    testWidgets('CapioSettingsCheckTile renders and updates value', (
      WidgetTester tester,
    ) async {
      bool value = false;

      await tester.pumpWidget(
        buildTestApp(
          StatefulBuilder(
            builder: (context, setState) {
              return CapioSettingsCheckTile(
                title: 'Use Mobile Data',
                value: value,
                onChanged: (newValue) {
                  setState(() {
                    value = newValue;
                  });
                },
              );
            },
          ),
        ),
      );

      expect(find.text('Use Mobile Data'), findsOneWidget);
      expect(find.byType(CapioCheckbox), findsOneWidget);

      await tester.tap(find.byType(CapioSettingsCheckTile));
      await tester.pumpAndSettle();

      expect(value, isTrue);
    });

    testWidgets('CapioSettingsSliderTile renders', (WidgetTester tester) async {
      await tester.pumpWidget(
        buildTestApp(
          CapioSettingsSliderTile(
            title: 'Volume',
            value: 0.5,
            onChanged: (val) {},
          ),
        ),
      );

      expect(find.text('Volume'), findsOneWidget);
      expect(find.byType(CapioSlider), findsOneWidget);
    });

    testWidgets('CapioSettingsDropdownTile renders and handles tap', (
      WidgetTester tester,
    ) async {
      bool tapped = false;

      await tester.pumpWidget(
        buildTestApp(
          CapioSettingsDropdownTile(
            title: 'Language',
            selectedValue: 'English',
            onTap: () {
              tapped = true;
            },
          ),
        ),
      );

      expect(find.text('Language'), findsOneWidget);
      expect(find.text('English'), findsOneWidget);

      await tester.tap(find.byType(CapioSettingsDropdownTile));
      await tester.pumpAndSettle();

      expect(tapped, isTrue);
    });
  });
}
