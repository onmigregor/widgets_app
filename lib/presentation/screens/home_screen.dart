import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/menu/menu_items.dart';
import 'package:flutter_application_1/presentation/screens/buttons/buttons_screens.dart';
import 'package:flutter_application_1/presentation/screens/cards/cards_screens.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter + Material 3'),
      ),
      body: _HomeView()
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: appMenuItems.length,
      itemBuilder: (context, index) {
        final item = appMenuItems[index];
        return _CustomListTile(item: item);
      },
    );
  }
}

class _CustomListTile extends StatelessWidget {
  const _CustomListTile({
    required this.item,
  });

  final MenuItem item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(item.icon, color: colorScheme.primary),
      trailing: Icon(Icons.arrow_forward, color: colorScheme.primary),
      title: Text(item.title),
      subtitle: Text(item.subTitle),
      onTap: () {
        Navigator.pushNamed(context, item.route);
      },
    );
  }
}