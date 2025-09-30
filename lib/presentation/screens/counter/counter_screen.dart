import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});
  static const routeName = 'counter_screen';

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            // Incrementa el contador
            _counter++;
          });
        },
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(title: const Text('Counter Screen')),
      body: Center(
        child: Text('Valor del contador: $_counter', style: Theme.of(context).textTheme.titleLarge),
      ),
    );
  }
}
