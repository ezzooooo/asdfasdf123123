import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_test/pages/home/home_page.dart';
import 'package:flutter_web_test/provider/auth_provider.dart';
import 'package:flutter_web_test/route/jwl_route.dart';
import 'package:go_router/go_router.dart';

final String initialLocation = JwlRoute.HomePage.absolutePath;

final GlobalKey<NavigatorState> _rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');

final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.read(authProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: initialLocation,
    redirect: (context, state) => auth.redirect(state),
    refreshListenable: auth,
    errorBuilder: (context, state) => const Text('Error'),
    routes: [
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: JwlRoute.HomePage.path,
        name: JwlRoute.HomePage.name,
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
});
