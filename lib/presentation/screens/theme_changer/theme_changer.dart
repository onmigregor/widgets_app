import  'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/providers/theme_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class ThemeChangerScreen extends ConsumerWidget {
  static const String routeName = 'theme-changer';
  const ThemeChangerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isDarkModeEnabled =  ref.watch(themeNotifierProvider).isDarkMode;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Changer Screen'),
        actions: [
           IconButton(
            icon: Icon(isDarkModeEnabled ? Icons.dark_mode : Icons.light_mode),
            onPressed: () {              
              ref.read( themeNotifierProvider.notifier).toggleDarkMode();
            },
          ),
        ], 
      ),
      body: _ThemeChangerView(),
    );
  }
}

class _ThemeChangerView extends ConsumerWidget {

  @override
  Widget build(BuildContext context, WidgetRef ref) {
  final List<Color> colors = ref.watch(colorListProvider);  
  
  final int selectedColorIndex = ref.watch(themeNotifierProvider).selectedTheme;
    return ListView.builder(
      itemCount: colors.length,
      itemBuilder: (context, index) {
        final Color color = colors[index];
        return RadioListTile(
          title: Text('Este color', style: TextStyle(color: color)),
          // ignore: deprecated_member_use
          subtitle: Text('${color.value}'),
          activeColor: color,
          value: index,
          groupValue: selectedColorIndex,
          onChanged: (value) {
            if (value != null) {
              ref.read(themeNotifierProvider.notifier).changeColor(value);
            }
          },
        );      
      },
    );
  }
}