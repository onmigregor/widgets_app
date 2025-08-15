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

  AppThemes({
    required this.selectedTheme
  }):assert(selectedTheme >= 0 && selectedTheme < colorList.length, 'Color index out of range it is $selectedTheme');

  ThemeData getTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: colorList[selectedTheme]
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false
      )
    );
  }
}