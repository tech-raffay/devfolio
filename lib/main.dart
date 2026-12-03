import 'package:flutter/material.dart';

import 'screens/main_navigation_screen.dart';
import 'screens/project_details_screen.dart';
import 'screens/product_details_screen.dart';
import 'theme/app_theme.dart';

/// Every Flutter application starts in [main].
void main() {
  runApp(const DevFolioApp());
}

/// The root widget owns the small piece of state used by the theme toggle.
class DevFolioApp extends StatefulWidget {
  const DevFolioApp({this.startInDarkMode = false, super.key});

  /// Helpful for previews and tests; the normal app still starts in light mode.
  final bool startInDarkMode;

  @override
  State<DevFolioApp> createState() => _DevFolioAppState();
}

class _DevFolioAppState extends State<DevFolioApp> {
  // A bool is ideal here because the app has two theme choices.
  late bool _isDarkMode;

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.startInDarkMode;
  }

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode; // The ! operator reverses the value.
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DevFolio',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/',
      routes: <String, WidgetBuilder>{
        '/': (BuildContext context) => MainNavigationScreen(
              isDarkMode: _isDarkMode,
              onThemeToggle: _toggleTheme,
            ),
        ProjectDetailsScreen.routeName: (BuildContext context) =>
            const ProjectDetailsScreen(),
        ProductDetailsScreen.routeName: (BuildContext context) =>
            const ProductDetailsScreen(),
      },
    );
  }
}
