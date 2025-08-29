import 'package:flutter/material.dart';

final card = <Map<String, dynamic>>[    
  {'elevation': 1.0, 'label': 'Card Elevation 1.0'},
  {'elevation': 2.0, 'label': 'Card Elevation 2.0'},
  {'elevation': 3.0, 'label': 'Card Elevation 3.0'},
  {'elevation': 4.0, 'label': 'Card Elevation 4.0'},
  {'elevation': 5.0, 'label': 'Card Elevation 5.0'}
];

class CardsScreens extends StatelessWidget {
  static const String routeName = 'cards_screen';
  const CardsScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Cards Screens'),
        ),
        body: _CardsViews(),
    );
  }
}

class _CardsViews extends StatelessWidget {
  const _CardsViews();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ...card.map((e) => _CardWidget1(elevation: e['elevation'], label: e['label'])),
          ...card.map((e) => _CardWidget2(elevation: e['elevation'], label: e['label'])),
          ...card.map((e) => _CardWidget3(elevation: e['elevation'], label: e['label'])),
          ...card.map((e) => _CardWidget4(elevation: e['elevation'], label: e['label'])),
          const SizedBox(height: 50),
        ]
      ),
    );
  }
}




class _CardWidget1 extends StatelessWidget {
  

  final String label;
  final double elevation;
  const _CardWidget1({
    required this.label,
    required this.elevation
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon(Icons.more_vert_outlined),
                onPressed: () {
                  // Handle button press
                },
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardWidget2 extends StatelessWidget {

  final String label;
  final double elevation;
  const _CardWidget2({
    required this.label,
    required this.elevation
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Theme.of(context).colorScheme.outline
        ),
        borderRadius:  BorderRadius.circular(20)
        ),
      elevation: elevation,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon(Icons.more_vert_outlined),
                onPressed: () {
                  // Handle button press
                },
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text('$label - outline'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardWidget3 extends StatelessWidget {
  

  final String label;
  final double elevation;
  const _CardWidget3({
    required this.label,
    required this.elevation
  });

  @override
  Widget build(BuildContext context) {

    final surfaceVariantColor = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Card(
      color: surfaceVariantColor,
      elevation: elevation,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon(Icons.more_vert_outlined),
                onPressed: () {
                  // Handle button press
                },
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text('$label - filled'),
            ),
          ],
        ),
      ),
    );
  }
}


class _CardWidget4 extends StatelessWidget {
  static const Color _overlayColor = Color.fromARGB(128, 0, 0, 0); // 0.5 opacity

  final String label;
  final double elevation;
  const _CardWidget4({
    required this.label,
    required this.elevation
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      elevation: elevation,
      child: Stack(
        children: [
          Image.network(
            'https://picsum.photos/id/${elevation.toInt()}/600/250',
            height: 250,
            fit: BoxFit.cover,
            width: double.infinity,
          ),
          Align(
            alignment: Alignment.topRight,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white70,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20))
              ),
              child: IconButton(
                onPressed: () {
                  // Handle button press
                },
                icon: Icon(Icons.more_vert_outlined),
              ),
            ),
          ),
        ],
      ),
    );
  }
}









