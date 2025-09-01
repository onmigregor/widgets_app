import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  static const routeName ='progress_screen';

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: const Text('Progress Indicators'),
      ),
      body: _ProgressView()
    );
  }
}

class _ProgressView extends StatelessWidget {
  const _ProgressView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: const [
          SizedBox(height: 20),
          Text('CircularProgressIndicator'),
          SizedBox(height: 20),
          CircularProgressIndicator(strokeWidth: 4.0, backgroundColor: Colors.black38),
          SizedBox(height: 20),
          Text('CircularLinearProgressController'),
          _ControllerLinearProgressIndicator(),
        ],
      ),
    );
  }
}

class _ControllerLinearProgressIndicator extends StatelessWidget {
  const _ControllerLinearProgressIndicator();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(

      stream: Stream.periodic(const Duration(milliseconds: 300), (value) {
        return (value * 2) / 100;
      }).takeWhile((value) => value <= 100),
      builder: (context, snapshot) {
        final finalValue = snapshot.data ?? 0;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
              children: [
            CircularProgressIndicator(value: finalValue, backgroundColor: Colors.amberAccent),
            SizedBox(width: 20),
            Expanded(child: LinearProgressIndicator(value: finalValue)),
          ],
        ),
      );
    });
  }
}