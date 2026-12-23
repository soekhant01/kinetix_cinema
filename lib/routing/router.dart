import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:kinetix_cinema/routing/routes.dart';
import 'package:kinetix_cinema/ui/home/widgets/home_screen.dart';

import '../ui/core/ui/main_shell.dart';
import '../ui/favorite/widgets/favorite_screen.dart';

final _router = GlobalKey<NavigatorState>();

GoRouter router = GoRouter(
  navigatorKey: _router,
  initialLocation: Routes.home,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainShell(navigationShell: navigationShell);
      },
      branches: [
        // home
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.home,
              name: 'Home',
              builder: (context, state) {
                return HomeScreen();
              },
            ),
          ],
        ),

        //  favorite
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.favorite,
              name: 'Favorite',
              builder: (context, state) {
                return FavoriteScreen();
              },
            ),
          ],
        ),
      ],
    ),
  ],
);
