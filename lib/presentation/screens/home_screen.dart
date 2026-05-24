import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../../core/theme/app_theme.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    if (!authState.isAuthenticated || authState.usuario == null) {
      Future.microtask(() => context.go('/login'));
      return const SizedBox.shrink();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panini World Cup 2026'),
        elevation: 0,
        actions: [
          PopupMenuButton(
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                child: const Text('Profile'),
                onTap: () {},
              ),
              PopupMenuItem(
                child: const Text('Logout'),
                onTap: () {
                  ref.read(authStateProvider.notifier).logout();
                  context.go('/login');
                },
              ),
            ],
          ),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.album),
            label: 'Album',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Add Sticker',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Trade',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Stats',
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildAlbumView();
      case 1:
        return _buildAddStickerView();
      case 2:
        return _buildTradeView();
      case 3:
        return _buildStatsView();
      default:
        return _buildAlbumView();
    }
  }

  Widget _buildAlbumView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.album, size: 80, color: AppTheme.accentGold),
          const SizedBox(height: 20),
          const Text(
            'My Album',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => context.go('/album'),
            child: const Text('View Album'),
          ),
        ],
      ),
    );
  }

  Widget _buildAddStickerView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_circle_outline, size: 80, color: AppTheme.accentRed),
          const SizedBox(height: 20),
          const Text(
            'Add Stickers',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => context.go('/register-sticker'),
            child: const Text('Register Sticker'),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => context.go('/in-person-validation'),
            child: const Text('In-Person Validation'),
          ),
        ],
      ),
    );
  }

  Widget _buildTradeView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.swap_horiz, size: 80, color: AppTheme.accentGold),
          const SizedBox(height: 20),
          const Text(
            'Trades',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => context.go('/trade-dashboard'),
            child: const Text('My Trades'),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => context.go('/create-trade'),
            child: const Text('Create Trade'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bar_chart, size: 80, color: AppTheme.accentRed),
          const SizedBox(height: 20),
          const Text(
            'Statistics',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => context.go('/statistics'),
            child: const Text('View Statistics'),
          ),
        ],
      ),
    );
  }
}
