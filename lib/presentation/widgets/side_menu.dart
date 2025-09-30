import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/menu/menu_items.dart';
import 'package:go_router/go_router.dart';

class SideMenu extends StatefulWidget {

  final GlobalKey<ScaffoldState> scaffoldKey;
  const SideMenu({super.key, required this.scaffoldKey});

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  int navigationIndex = 1;
  @override
  Widget build(BuildContext context) {
    final hasNotch = MediaQuery.of(context).viewPadding.top > 35;
    return NavigationDrawer(
      selectedIndex: navigationIndex,
      onDestinationSelected: (value) => 
      setState(() {
        navigationIndex = value;
        final menuItem = appMenuItems[value];
        context.push(menuItem.route);
        widget.scaffoldKey.currentState?.closeDrawer();
      }),
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(28, hasNotch ? 24 : 16, 16, 10),
          child: Text(
            'Menu',
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        const Divider(thickness: 1, height: 1),
        const SizedBox(height: 10),
        ...appMenuItems.sublist(0, 2).asMap().entries.map((entry) {
          final menuItem = entry.value;
          return NavigationDrawerDestination(
            icon: Icon(menuItem.icon),
            label: Text(menuItem.title),
          );
        }),
        const Divider(thickness: 1, height: 1),
        const SizedBox(height: 10),
        Padding(padding:  const EdgeInsets.fromLTRB(28, 16, 16, 10),
         child: Text( 'More options',
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),),
        ...appMenuItems.sublist(3).asMap().entries.map((entry) {
          final menuItem = entry.value;
          return NavigationDrawerDestination(
            icon: Icon(menuItem.icon),
            label: Text(menuItem.title),
          );
        }),
      ],
    );
  }
}
