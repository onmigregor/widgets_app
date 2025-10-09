import 'package:flutter/material.dart';

class MenuItem {
  final String title;
  final String subTitle;
  final String route;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subTitle,
    required this.route,
    required this.icon,
  });
}

const appMenuItems = <MenuItem>[
  MenuItem(
    title: 'Botones',
    subTitle: 'Varios botones En flutter',
    route: '/buttons',
    icon: Icons.smart_button_outlined,
  ),
  MenuItem(
    title: 'Tarjetas',
    subTitle: 'Un contenedor estilizado',
    route: '/cards',
    icon: Icons.credit_card,
  ),
  MenuItem(
    title: 'Progress Indicators',
    subTitle: 'Generales y controlados',
    route: '/progress',
    icon: Icons.refresh_rounded,
  ),
  MenuItem(
    title: 'Snackbars y dialogs',
    subTitle: 'Indicadores de proceso',
    route: '/snackbar',
    icon: Icons.info_outline,
  ),
  MenuItem(
    title: 'Animated containers',
    subTitle: 'Contenedores animados en Flutter',
    route: '/animated',
    icon: Icons.check_box_outline_blank,
  ),
  MenuItem(
    title: 'UI Controls',
    subTitle: 'Controles de Flutter',
    route: '/ui-controls',
    icon: Icons.car_rental,
  ),
  MenuItem(
    title: 'Tutorial',
    subTitle: 'Un tutorial de la app',
    route: '/app-tutorial',
    icon: Icons.play_circle_outline,
  ),
  MenuItem(
    title: 'Infinite Scroll & Pull to refresh',
    subTitle: 'Listas infinitas y pull to refresh',
    route: '/infinite-scroll',
    icon: Icons.list,
  ),
  MenuItem(
    title: 'Counter Screen',
    subTitle: 'Contador con Riverpod',
    route: '/counter-screen',
    icon: Icons.numbers,
  ),
  MenuItem(
    title: 'Theme Changer',
    subTitle: 'Cambiar tema de la app',
    route: '/theme-changer',
    icon: Icons.color_lens_outlined,
  ),
];