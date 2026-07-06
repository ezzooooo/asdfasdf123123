import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_web_test/route/jwl_route.dart';

import 'token_provider.dart';

final List<String> unInspectRoutes = [
  JwlRoute.HomePage.absolutePath,
];

final authProvider =
    ChangeNotifierProvider<AuthProvider>((ref) => AuthProvider(ref: ref));

class AuthProvider extends ChangeNotifier {
  final Ref ref;

  AuthProvider({required this.ref}) {
    ref.listen(tokenProvider, (previous, next) {
      if (previous != next) {
        notifyListeners();
      }
    });
  }

  Future<String?> redirect(GoRouterState state) async {
    final currentUri = state.uri.toString();

    // final isValidToken = await ref.read(tokenProvider.notifier).isValidToken();

    // if (!isValidToken) {
    //   if (unInspectRoutes.contains(currentUri)) {
    //     return null;
    //   }
    //   return JwlRoute.LoginPage.absolutePath;
    // }

    return null;
  }
}
