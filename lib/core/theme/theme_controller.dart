import 'package:flutter/material.dart';

/// Holds the app's current ThemeMode as a ValueNotifier so any widget
/// (like SettingsScreen) can change it and MaterialApp rebuilds instantly.
class ThemeController {
  ThemeController._();
  static final ValueNotifier<ThemeMode> themeMode =
      ValueNotifier<ThemeMode>(ThemeMode.system);
}
