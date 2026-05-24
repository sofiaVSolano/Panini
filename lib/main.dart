import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:panini_dam/core/theme/app_theme.dart';
import 'package:panini_dam/presentation/routes.dart';

void main() {
  runApp(
    const ProviderScope(
      child: PaniniDAMApp(),
    ),
  );
}

class PaniniDAMApp extends StatelessWidget {
  const PaniniDAMApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Panini World Cup 2026',
      theme: AppTheme.darkTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
