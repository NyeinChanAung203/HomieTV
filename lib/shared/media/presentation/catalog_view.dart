import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/api_failure.dart';
import '../../../core/widgets/content_status.dart';
import '../domain/media.dart';
import 'catalog_controller.dart';
import 'catalog_filters.dart';
import 'poster_grid.dart';

class CatalogView extends ConsumerWidget {
  const CatalogView({
    super.key,
    required this.type,
    required this.emptyMessage,
  });

  final MediaType type;
  final String emptyMessage;

  static String _failureMessage(Object error) => switch (error) {
    ApiFailure(kind: ApiFailureKind.offline) => 'Network unavailable.',
    _ => 'Couldn’t load titles.',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(catalogFiltersProvider(type));
    final genre = filters.genre;
    final provider = catalogProvider(catalogQuery(type, genreId: genre?.id));
    final catalog = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    Future<void> refresh() async {
      try {
        await controller.refresh();
      } catch (error) {
        if (context.mounted && ref.read(provider).hasValue) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(_failureMessage(error))));
        }
      }
    }

    final empty = genre == null
        ? emptyMessage
        : type == MediaType.movie
        ? 'No movies found in ${genre.name}.'
        : 'No series found in ${genre.name}.';

    final grid = RefreshIndicator(
      onRefresh: refresh,
      child: catalog.when(
        skipError: true,
        loading: PosterGrid.loading,
        error: (error, _) => _status(
          ContentStatus.retry(
            message: _failureMessage(error),
            onRetry: refresh,
          ),
        ),
        data: (content) {
          final items = content.page.items;
          if (items.isEmpty) {
            return _status(ContentStatus(message: empty));
          }
          final Widget? footer = switch (content) {
            CatalogState(loadingMore: true) => const Padding(
              padding: EdgeInsets.all(16),
              child: Center(
                child: CircularProgressIndicator(
                  semanticsLabel: 'Loading more titles',
                ),
              ),
            ),
            CatalogState(loadMoreError: final Object error) =>
              ContentStatus.retry(
                message: _failureMessage(error),
                onRetry: () => controller.loadMore(retry: true),
              ),
            _ => null,
          };
          return NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              final towardsEnd = switch (notification) {
                ScrollUpdateNotification(:final scrollDelta) =>
                  (scrollDelta ?? 0) > 0,
                OverscrollNotification(:final overscroll) => overscroll > 0,
                _ => false,
              };
              if (notification.depth == 0 &&
                  notification.metrics.axis == Axis.vertical &&
                  towardsEnd &&
                  notification.metrics.extentAfter < 320) {
                controller.loadMore();
              }
              return false;
            },
            child: PosterGrid(
              key: PageStorageKey((type, genre?.id)),
              items: items,
              footer: footer,
              physics: const AlwaysScrollableScrollPhysics(),
              onSelected: (media) => context.pushNamed<void>(
                'details',
                pathParameters: {
                  'type': media.key.type.name,
                  'id': media.key.id.toString(),
                },
                extra: media,
              ),
            ),
          );
        },
      ),
    );
    return Column(
      children: [
        if (genre != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text(genre.name, textAlign: TextAlign.center),
          ),
        Expanded(child: grid),
      ],
    );
  }

  Widget _status(Widget child) => CustomScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
  );
}
