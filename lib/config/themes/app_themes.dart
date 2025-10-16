import 'package:flutter/material.dart';


const colorList = <Color>[
  Colors.red,
  Colors.pink,
  Colors.purple,
  Colors.deepPurple,
  Colors.indigo,
  Colors.blue,
  Colors.lightBlue,
  Colors.cyan,
  Colors.teal,
  Colors.green,
  Colors.lightGreen,
  Colors.lime,
  Colors.yellow,
  Colors.amber,
  Colors.orange,
  Colors.deepOrange,
  Colors.brown,
  Colors.grey,
  Colors.blueGrey,
];
class AppThemes {

  final int selectedTheme;
  final bool isDarkMode;

  AppThemes({
    this.selectedTheme = 0,
    this.isDarkMode = false,
  }):assert(selectedTheme >= 0 && selectedTheme < colorList.length, 'Color index out of range it is $selectedTheme');

  ThemeData getTheme() {
    final brightness = isDarkMode ? Brightness.dark : Brightness.light;
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: colorList[selectedTheme],
        brightness: brightness,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
      ),
    );
  }

  
  AppThemes copyWith({
    int? selectedTheme,
    bool? isDarkMode,
  }) {
    return AppThemes(
      selectedTheme: selectedTheme ?? this.selectedTheme,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }
}