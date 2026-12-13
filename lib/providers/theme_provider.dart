import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.light;

  ThemeMode get mode => _mode;
  bool get isDark => _mode == ThemeMode.dark;

  void toggle(bool value) {
    final newMode = value ? ThemeMode.dark : ThemeMode.light;
    if (_mode != newMode) {
      _mode = newMode;
      notifyListeners();
    }
  }

  void setMode(ThemeMode newMode) {
    if (_mode != newMode) {
      _mode = newMode;
      notifyListeners();
    }
  }
}
