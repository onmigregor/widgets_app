import 'package:flutter_application_1/config/themes/app_themes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final isDarkModeProvider = StateProvider<bool>((ref) => false);

final colorListProvider = Provider((ref) => colorList);

final selectedColorProvider = StateNotifierProvider<ThemeNotifier, AppThemes>(
  (ref) => ThemeNotifier(),
);

final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, AppThemes>(
  (ref) => ThemeNotifier(),
);

class ThemeNotifier extends StateNotifier<AppThemes> {
  ThemeNotifier()
      : super(AppThemes());

  void toggleDarkMode() {
    state = state.copyWith(isDarkMode: !state.isDarkMode);
  }

  void changeColor(int selectedColor) {
    state = state.copyWith(selectedTheme: selectedColor);
  }
}
  