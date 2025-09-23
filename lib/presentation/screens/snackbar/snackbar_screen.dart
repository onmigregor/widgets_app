import 'package:flutter/material.dart';

class SnackbarScreen extends StatelessWidget {
  const SnackbarScreen({super.key});

  static const routeName ='snackbar_screen';

void _showSnackbar(BuildContext context) {
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('Este es un Snackbar'),
      duration: Duration(seconds: 3),
      action: SnackBarAction(
        label: 'Deshacer',
        onPressed: () {
          // Acción de deshacer
        },
      ),
    ),
  );
}

void openDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Estas Seguro?'),
        content: Text('Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text('Cerrar'),
          ),
          FilledButton(onPressed: () {}, child: Text('Aceptar'))
        ],
      );
    },
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Snackbars y dialogs'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton(onPressed: () {
              showAboutDialog(context: context,
              children: [
                Text('Loressm ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.')
              ]);
            }, child: Text('Licencias usadas')),
            SizedBox(height: 16),
            FilledButton.tonal(onPressed: () {
              openDialog(context);
            }, child: Text('Mostrar Dialogo'))
          ],
        )
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showSnackbar(context);
        },
        icon: const Icon(Icons.info_outline),
        label: const Text('Mostrar Snackbar'),
      ),
    );
  }
}