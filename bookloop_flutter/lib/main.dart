import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/client_provider.dart';
import 'app/router.dart';
import 'core/services/fcm_service.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FcmService.initializeSafely();
  final client = await createBookLoopClient();

  runApp(
    ProviderScope(
      overrides: [clientProvider.overrideWithValue(client)],
      child: const BookLoopApp(),
    ),
  );
}

class BookLoopApp extends ConsumerWidget {
  const BookLoopApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'BookLoop',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: router,
    );
  }
}
