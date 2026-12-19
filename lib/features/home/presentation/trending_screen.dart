import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/api_failure.dart';
import '../../../core/widgets/content_status.dart';
import '../../../shared/media/domain/media.dart';
import '../../../shared/media/presentation/media_navigation.dart';
import '../../../shared/media/presentation/poster_grid.dart';
import '../../../shared/media/presentation/trending_controller.dart';

class TrendingScreen extends ConsumerWidget {
  const TrendingScreen({super.key, required this.type});

  final MediaType type;

  String get _title =>
      type == MediaType.movie ? 'Trending Movies' : 'Trending Series';

  String get _subject =>
      type == MediaType.movie ? 'trending movies' : 'trending series';

  String _failureMessage(Object error) => switch (error) {
    ApiFailure(kind: ApiFailureKind.offline) => 'Network unavailable.',
    _ => 'Couldn’t load $_subject.',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = trendingProvider(type);
    final trending = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    Future<void> refresh() async {
      try {
        await controller.refresh();
      } catch (_) {
        // The error state is rendered in place of the list.
      }
    }

    final content = trending.when(
      skipError: true,
      loading: PosterGrid.loading,
      error: (error, _) => _status(
        ContentStatus.retry(message: _failureMessage(error), onRetry: refresh),
      ),
      data: (state) {
        if (state.items.isEmpty) {
          return _status(ContentStatus(message: 'No $_subject available.'));
        }
        final Widget? footer = switch (state) {
          TrendingState(loadingMore: true) => const Padding(
            padding: EdgeInsets.all(16),
            child: Center(
              child: CircularProgressIndicator(
                semanticsLabel: 'Loading more titles',
              ),
            ),
          ),
          TrendingState(loadMoreError: final Object error) =>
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
            items: state.items,
            footer: footer,
            physics: const AlwaysScrollableScrollPhysics(),
            onSelected: (media) => openMediaDetails(context, media),
          ),
        );
      },
    );

    return Scaffold(
      appBar: AppBar(title: Text(_title)),
      body: SafeArea(
        top: false,
        child: RefreshIndicator(onRefresh: refresh, child: content),
      ),
    );
  }

  Widget _status(Widget child) => CustomScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
  );
}
