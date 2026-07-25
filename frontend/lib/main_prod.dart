import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/config/env_config.dart';
import 'core/storage/local_cache.dart';
import 'main.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  EnvConfig.initialize(EnvConfig.prod);
  await LocalCacheService.init();

  runApp(
    const ProviderScope(
      child: InstantDMApp(),
    ),
  );
}
