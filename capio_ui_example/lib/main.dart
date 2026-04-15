import 'package:capio_ui/capio_ui.dart';
import 'package:flutter/widgets.dart';

import 'views/application_view.dart';
import 'views/base_view.dart';
import 'views/tokens_view.dart';

void main() {
  runApp(const CapioUIExampleApp());
}

enum ThemeMode { system, light, dark }

class CapioUIExampleApp extends StatefulWidget {
  const CapioUIExampleApp({super.key});

  @override
  State<CapioUIExampleApp> createState() => _CapioUIExampleAppState();
}

class _CapioUIExampleAppState extends State<CapioUIExampleApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      title: 'Capio UI Catalog',
      color: const Color(0xFF000000),
      pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) {
        return PageRouteBuilder<T>(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) =>
              builder(context),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
      builder: (context, child) {
        final platformBrightness = MediaQuery.platformBrightnessOf(context);
        final isDark =
            _themeMode == ThemeMode.dark ||
            (_themeMode == ThemeMode.system &&
                platformBrightness == Brightness.dark);

        final capioThemeData = isDark
            ? CapioThemeData.dark()
            : CapioThemeData.light();

        return CapioTheme(
          data: capioThemeData,
          child: DefaultTextStyle(
            style: CapioTypography.body.copyWith(
              color: capioThemeData.foreground,
              decoration: TextDecoration.none, // Inherit text styling properly
            ),
            child: ColoredBox(color: capioThemeData.background, child: child!),
          ),
        );
      },
      home: CatalogHomeScreen(onToggleTheme: _toggleTheme),
    );
  }
}

class CatalogHomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const CatalogHomeScreen({super.key, required this.onToggleTheme});

  @override
  State<CatalogHomeScreen> createState() => _CatalogHomeScreenState();
}

class _CatalogHomeScreenState extends State<CatalogHomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _views = const [
    TokensView(),
    BaseComponentsView(),
    ApplicationComponentsView(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return SafeArea(
      child: Column(
        children: [
          // Custom Top Header
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: theme.border)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Capio UI Catalog',
                  style: CapioTypography.h4.copyWith(color: theme.foreground),
                ),
                CapioInteractive(
                  onTap: widget.onToggleTheme,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: theme.muted,
                      shape: BoxShape.circle,
                    ),
                    child: Text('🌗', style: CapioTypography.body),
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: CapioTabs(
                tabs: const ['Tokens', 'Base', 'Application'],
                initialIndex: _currentIndex,
                onChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              ),
            ),
          ),

          // Main Body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: _views[_currentIndex],
            ),
          ),
        ],
      ),
    );
  }
}
