import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/album/album_screen.dart';
import 'screens/album/team_album_screen.dart';
import 'screens/sticker/sticker_registration_screen.dart';
import 'screens/sticker/in_person_validation_screen.dart';
import 'screens/trade/trade_create_screen.dart';
import 'screens/trade/trade_dashboard_screen.dart';
import 'screens/stats/statistics_screen.dart';
import 'screens/home_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const LoginScreen(),
      ),
    ),
    GoRoute(
      path: '/register',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const RegisterScreen(),
      ),
    ),
    GoRoute(
      path: '/home',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const HomeScreen(),
      ),
    ),
    GoRoute(
      path: '/album',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const AlbumScreen(),
      ),
    ),
    GoRoute(
      path: '/team-album/:iso3',
      pageBuilder: (context, state) {
        final iso3 = state.pathParameters['iso3']!;
        return MaterialPage(
          key: state.pageKey,
          child: TeamAlbumScreen(iso3: iso3),
        );
      },
    ),
    GoRoute(
      path: '/register-sticker',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const StickerRegistrationScreen(),
      ),
    ),
    GoRoute(
      path: '/in-person-validation',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const InPersonValidationScreen(),
      ),
    ),
    GoRoute(
      path: '/create-trade',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const TradeCreateScreen(),
      ),
    ),
    GoRoute(
      path: '/trade-dashboard',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const TradeDashboardScreen(),
      ),
    ),
    GoRoute(
      path: '/statistics',
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const StatisticsScreen(),
      ),
    ),
  ],
);
