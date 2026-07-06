import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_test/api/jwl_client.dart';
import 'package:flutter_web_test/build_env.dart';
import 'package:flutter_web_test/route/jwl_route_config.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Env.init();
  usePathUrlStrategy();
  JwlClient.initialize();

  runApp(
    const ProviderScope(
      child: JwlApp(),
    ),
  );
}

class JwlApp extends ConsumerStatefulWidget {
  const JwlApp({super.key});

  @override
  ConsumerState<JwlApp> createState() => _JwlAppState();
}

class _JwlAppState extends ConsumerState<JwlApp> {
  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      routerConfig: router,
      title: 'Jwl',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      builder: (context, child) => child!,
    );
  }
}
