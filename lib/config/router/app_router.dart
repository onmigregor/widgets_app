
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
      path: '/progress',
      builder: (context, state) => const ProgressScreen(),
    ),
    GoRoute(
      path: '/snackbar',
      builder: (context, state) => const SnackbarScreen(),
    )
  ],
);