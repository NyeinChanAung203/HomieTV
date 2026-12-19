import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/content_status.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/home/presentation/trending_screen.dart';
import '../features/media_details/presentation/media_details_screen.dart';
import '../features/movies/presentation/movies_screen.dart';
import '../features/search/presentation/search_screen.dart';
import '../features/series/presentation/series_screen.dart';
import '../features/watchlist/presentation/watchlist_screen.dart';
import '../shared/media/domain/media.dart';
import 'app_shell.dart';

GoRouter createAppRouter() => GoRouter(
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AppShell(shell: shell),
      branches: [
        _branch('/', const HomeScreen()),
        _branch('/movies', const MoviesScreen()),
        _branch('/series', const SeriesScreen()),
        _branch('/watchlist', const WatchlistScreen()),
      ],
    ),
    GoRoute(
      path: '/search',
      name: 'search',
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: '/details/:type/:id',
      name: 'details',
      builder: (context, state) {
        final media = state.extra;
        return switch (media) {
          MediaSummary() => MediaDetailsScreen(media: media),
          _ => const _Destination(
            title: 'Details',
            message: 'This title is unavailable.',
          ),
        };
      },
    ),
    GoRoute(
      path: '/trending/:type',
      name: 'trending',
      builder: (context, state) => switch (state.pathParameters['type']) {
        'movies' => const TrendingScreen(type: MediaType.movie),
        'series' => const TrendingScreen(type: MediaType.series),
        _ => const _Destination(
          title: 'Trending',
          message: 'This list is unavailable.',
        ),
      },
    ),
  ],
);

StatefulShellBranch _branch(String path, Widget screen) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (context, state) => screen)],
);

class _Destination extends StatelessWidget {
  const _Destination({required this.title, this.message});

  final String title;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final status = message;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: status == null ? null : ContentStatus(message: status),
    );
  }
}
