import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/counter_provider.dart';
import '../../providers/theme_provider.dart';

// ignore: use_key_in_widget_constructors

class CounterScreen extends ConsumerWidget {
  static const String routeName = 'counter-screen';

  const CounterScreen({super.key});
  @override
  
  Widget build(BuildContext context, WidgetRef ref) {
    final int clicksCounter = ref.watch(counterProvider);
    final bool isDarkModeEnabled = ref.watch(isDarkModeProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(counterProvider.notifier).state++;
        },
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(
        title: const Text('Counter Screen'),
        actions: [
          IconButton(
            icon: Icon(isDarkModeEnabled ? Icons.dark_mode : Icons.light_mode),
            onPressed: () {
              ref.read(isDarkModeProvider.notifier).state = !isDarkModeEnabled;
            },
          ),
        ],
      ),
      body: Center(
        child: Text('Valor del contador: $clicksCounter', style: Theme.of(context).textTheme.titleLarge),
      ),
    );
}
}
