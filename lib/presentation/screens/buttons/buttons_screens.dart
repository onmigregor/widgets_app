import 'package:flutter/material.dart';

class ButtonsScreens extends StatelessWidget {
  static const String routeName = 'buttons_screen';
  const ButtonsScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Buttons Screens'),
        ),
        body: _ButtonsViews(),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
    );
  }
}

class _ButtonsViews extends StatelessWidget {
  const _ButtonsViews();

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      width: double.infinity,
      child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 0.0),
      child: SizedBox(
        child: Wrap(
          spacing: 30.0,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {},
            child: const Text('Elevated Button'),
          ),
           const ElevatedButton(
              onPressed: null,
              child:  Text('Elevated Button Disabled'),
          ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.access_alarm_rounded),
              label: const Text('Elevated Button Icon'),
            ),
            FilledButton(onPressed: () {}, child: const Text('Filled Button')),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.access_alarm_rounded),
              label: const Text('Filled Button Icon'),
            ),
            const CustomButton(),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.app_registration_rounded),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.app_registration_rounded),
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(Colors.blue),
                foregroundColor: WidgetStateProperty.all(Colors.white),
              ),
            ),
            
          ],
        ),
      ),
    ));  
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.primary,  
      borderRadius: BorderRadius.circular(30.0),
      child: InkWell(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(10.20),
        child: const Text('Custom Button', style: TextStyle(color: Colors.white)),
      ),
      ),
      
    );
  }
}
