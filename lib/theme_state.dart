 // theme_state.dart
import 'package:flutter/material.dart';

// This will notify listeners when dark mode changes
class ThemeState {
  static ValueNotifier<bool> isDarkMode = ValueNotifier(false);

  static void toggleDarkMode() {
    isDarkMode.value = !isDarkMode.value;
  }
}
