
import 'package:go_router/go_router.dart';
import '../../presentation/screens/screens.dart';

  

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      name: HomeScreen.routeName,
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      name: ButtonsScreens.routeName,
      path: '/buttons',
      builder: (context, state) => const ButtonsScreens(),
    ),
    GoRoute(
      name: CardsScreens.routeName, 
      path: '/cards',
      builder: (context, state) => const CardsScreens(),
    ),
    GoRoute(
      name: ProgressScreen.routeName,
      path: '/progress',
      builder: (context, state) => const ProgressScreen(),
    ),
    GoRoute(
      name: SnackbarScreen.routeName,
      path: '/snackbar',
      builder: (context, state) => const SnackbarScreen(),
    ),
    GoRoute(
      name: AnimatedScreen.routeName,
      path: '/animated',
      builder: (context, state) => const AnimatedScreen(),
    ),
    GoRoute(
      name: UiControlsScreen.routeName,
      path: '/ui-controls',
      builder: (context, state) => const UiControlsScreen(),
    ),
    GoRoute(
      name: AppTutorialScreen.routeName,
      path: '/app-tutorial',
      builder: (context, state) => const AppTutorialScreen(),
    ),
    GoRoute(
      name: InfiniteScrollScreen.routeName,
      path: '/infinite-scroll',
      builder: (context, state) => const InfiniteScrollScreen(),
    ),
    GoRoute(
      name: CounterScreen.routeName,
      path: '/counter-screen',
      builder: (context, state) => CounterScreen(),
    ),
    GoRoute(path:'/theme-changer', 
      name: ThemeChangerScreen.routeName,
      builder: (context, state) => const ThemeChangerScreen(),
    ),
  ],
);

// Make sure you navigate using: context.go('/counter-screen')