import 'package:flutter/material.dart';

class UiControlsScreen extends StatelessWidget {
  const UiControlsScreen({super.key});

  static const routeName = 'ui_controls_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ui Controls Screen')),
      body: _UiControlsView(),
    );
  }
}

class _UiControlsView extends StatefulWidget {
  const _UiControlsView();

  @override
  State<_UiControlsView> createState() => _UiControlsViewState();
}

  bool isDeveloperMode = true;
  enum Transportation { car, plane, boat }
  bool wantsBreakfast = false;
  bool wantsLunch = false;
  bool wantsDinner = false;

class _UiControlsViewState extends State<_UiControlsView> {
  Transportation selectedTransportation = Transportation.car;
  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const ClampingScrollPhysics(),
      children: [
        SwitchListTile.adaptive(
          title: const Text('Developer Mode'),
          subtitle: const Text('Controles de aplicación'),
          value: isDeveloperMode,
          onChanged: (value) => setState(() {
            isDeveloperMode = !isDeveloperMode;
          }),
        ),
        const Divider(),
        CheckboxListTile.adaptive(
          title: const Text('Modo oscuro'),
          subtitle: const Text('Cambiar tema de la aplicación'),
          value: true,
          onChanged: (value) {},
        ),

        ExpansionTile(
          title: const Text('Vehículo de transporte'),
          subtitle: Text('$selectedTransportation'),
          children: [
            RadioListTile<int>(
              title: const Text('Carro'),
              subtitle: const Text(
                'Opción para seleccionar el medio de transporte carro',
              ),
              value: Transportation.car.index,
              groupValue: selectedTransportation.index,
              onChanged: (value) {
                setState(() {
                  selectedTransportation = Transportation.car;
                });
              },
            ),
            RadioListTile<int>(
              title: const Text('Avión'),
              subtitle: const Text(
                'Opción para seleccionar el medio de transporte avión',
              ),
              value: Transportation.plane.index,
              groupValue: selectedTransportation.index,
              onChanged: (value) {
                setState(() {
                  selectedTransportation = Transportation.plane;
                });
              },
            ),
            RadioListTile<int>(
              title: const Text('Barco'),
              subtitle: const Text(
                'Opción para seleccionar el medio de transporte barco',
              ),
              value: Transportation.boat.index,
              groupValue: selectedTransportation.index,
              onChanged: (value) {
                setState(() {
                  selectedTransportation = Transportation.boat;
                });
              },
            ),
          ],
        ),
        CheckboxListTile(
          title: const Text('¿Desayuno?'),
          subtitle: const Text('Opción para seleccionar si se desea desayuno'),
          value: wantsBreakfast,
          onChanged: (value) => setState(() {
            wantsBreakfast = !wantsBreakfast;
          }),
        ),
        CheckboxListTile(
          title: const Text('¿Almuerzo?'),
          subtitle: const Text('Opción para seleccionar si se desea almuerzo'),
          value: wantsLunch,
          onChanged: (value) => setState(() {
            wantsLunch = !wantsLunch;
          }),
        ),
        CheckboxListTile(
          title: const Text('¿Cena?'),
          subtitle: const Text('Opción para seleccionar si se desea cena'),
          value: wantsDinner,
          onChanged: (value) => setState(() {
            wantsDinner = !wantsDinner;
          }),
        ),
      ],
    );
  }
}
