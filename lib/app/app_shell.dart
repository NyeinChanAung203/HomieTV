import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/watchlist/presentation/watchlist_controller.dart';
import '../shared/media/domain/media.dart';
import '../shared/media/presentation/catalog_filter_button.dart';

class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(watchlistProvider);
    return Scaffold(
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
        onDestinationSelected: (index) => shell.goBranch(index),
        destinations: _destinations,
      ),
    );
  }
}
