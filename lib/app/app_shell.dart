import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/watchlist/presentation/watchlist_controller.dart';
import '../shared/media/domain/media.dart';
import '../shared/media/presentation/catalog_filter_button.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  static const _exitWindow = Duration(seconds: 2);
  static const _titles = ['HomieTV', 'Movies', 'Series', 'Watchlist'];
  static const _destinations = [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.movie_outlined),
      selectedIcon: Icon(Icons.movie),
      label: 'Movies',
    ),
    NavigationDestination(
      icon: Icon(Icons.tv_outlined),
      selectedIcon: Icon(Icons.tv),
      label: 'Series',
    ),
    NavigationDestination(
      icon: Icon(Icons.bookmark_border),
      selectedIcon: Icon(Icons.bookmark),
      label: 'Watchlist',
    ),
  ];

  DateTime? _lastBackPressed;

  void _handleBack() {
    final now = DateTime.now();
    final lastBackPressed = _lastBackPressed;
    if (lastBackPressed != null &&
        now.difference(lastBackPressed) <= _exitWindow) {
      SystemNavigator.pop();
      return;
    }
    _lastBackPressed = now;
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      const SnackBar(
        content: Text('Press back again to exit'),
        duration: _exitWindow,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shell = widget.shell;
    ref.watch(watchlistProvider);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _handleBack();
      },
      child: Scaffold(
        appBar: AppBar(
          title: shell.currentIndex == 0
              ? Image.asset(
                  'assets/images/logo_text.webp',
                  height: 30,
                  fit: BoxFit.contain,
                  semanticLabel: _titles[0],
                )
              : Text(_titles[shell.currentIndex]),
          actions: [
            IconButton(
              tooltip: 'Search',
              onPressed: () => context.pushNamed('search'),
              icon: const Icon(Icons.search),
            ),
            if (shell.currentIndex == 1)
              const CatalogFilterButton(type: MediaType.movie),
            if (shell.currentIndex == 2)
              const CatalogFilterButton(type: MediaType.series),
          ],
        ),
        body: SafeArea(top: false, bottom: false, child: shell),
        bottomNavigationBar: NavigationBar(
          selectedIndex: shell.currentIndex,
          onDestinationSelected: (index) {
            _lastBackPressed = null;
            shell.goBranch(index);
          },
          destinations: _destinations,
        ),
      ),
    );
  }
}
