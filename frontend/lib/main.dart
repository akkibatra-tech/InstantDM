import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/config/env_config.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'core/storage/local_cache.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  EnvConfig.initialize(EnvConfig.dev);
  await LocalCacheService.init();

  runApp(
    const ProviderScope(
      child: InstantDMApp(),
    ),
  );
}

class InstantDMApp extends StatelessWidget {
  const InstantDMApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: EnvConfig.instance.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}
