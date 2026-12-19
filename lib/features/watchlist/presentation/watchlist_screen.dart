import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/api_failure.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/content_status.dart';
import '../../../shared/media/domain/media.dart';
import '../../../shared/media/presentation/media_navigation.dart';
import '../../../shared/media/presentation/poster_grid.dart';
import 'watchlist_controller.dart';

enum WatchlistFilter { all, movies, series }

class WatchlistScreen extends ConsumerStatefulWidget {
  const WatchlistScreen({super.key});

  @override
  ConsumerState<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends ConsumerState<WatchlistScreen> {
  var _filter = WatchlistFilter.all;

  @override
  Widget build(BuildContext context) {
    final watchlist = ref.watch(watchlistProvider);

    return watchlist.when(
      skipError: true,
      loading: PosterGrid.loading,
      error: (error, _) => _status(
        ContentStatus.retry(
          message: switch (error) {
            ApiFailure(kind: ApiFailureKind.offline) => 'Network unavailable.',
            _ => 'Couldn’t load your watchlist.',
          },
          onRetry: () => ref.invalidate(watchlistProvider),
        ),
      ),
      data: (items) {
        if (items.isEmpty) {
          return _status(const _EmptyWatchlist());
        }
        final filtered = switch (_filter) {
          WatchlistFilter.all => items,
          WatchlistFilter.movies =>
            items.where((item) => item.key.type == MediaType.movie).toList(),
          WatchlistFilter.series =>
            items.where((item) => item.key.type == MediaType.series).toList(),
        };
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  _FilterChoice(
                    label: 'All',
                    selected: _filter == WatchlistFilter.all,
                    onSelected: () =>
                        setState(() => _filter = WatchlistFilter.all),
                  ),
                  _FilterChoice(
                    label: 'Movies',
                    selected: _filter == WatchlistFilter.movies,
                    onSelected: () =>
                        setState(() => _filter = WatchlistFilter.movies),
                  ),
                  _FilterChoice(
                    label: 'Series',
                    selected: _filter == WatchlistFilter.series,
                    onSelected: () =>
                        setState(() => _filter = WatchlistFilter.series),
                  ),
                ],
              ),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? _status(
                      ContentStatus(
                        message: _filter == WatchlistFilter.movies
                            ? 'No movies in your watchlist.'
                            : 'No series in your watchlist.',
                        actionLabel: 'Show all',
                        onAction: () =>
                            setState(() => _filter = WatchlistFilter.all),
                      ),
                    )
                  : PosterGrid(
                      items: filtered,
                      onSelected: (media) => openMediaDetails(context, media),
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _status(Widget child) => CustomScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
  );
}

class _FilterChoice extends StatelessWidget {
  const _FilterChoice({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
    );
  }
}

class _EmptyWatchlist extends StatelessWidget {
  const _EmptyWatchlist();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ExcludeSemantics(
              child: Icon(
                Icons.bookmark_border,
                size: 48,
                color: appSecondaryText,
              ),
            ),
            const SizedBox(height: 12),
            const Text('Your watchlist is empty.', textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              'Add titles from their details to keep them available offline.',
              style: text.bodySmall?.copyWith(color: appSecondaryText),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                FilledButton.icon(
                  onPressed: () =>
                      StatefulNavigationShell.of(context).goBranch(1),
                  icon: const Icon(Icons.movie_outlined),
                  label: const Text('Browse Movies'),
                ),
                FilledButton.tonalIcon(
                  onPressed: () =>
                      StatefulNavigationShell.of(context).goBranch(2),
                  icon: const Icon(Icons.tv_outlined),
                  label: const Text('Browse Series'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
