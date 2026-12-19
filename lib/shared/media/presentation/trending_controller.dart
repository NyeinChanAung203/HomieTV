import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/api_failure.dart';
import '../domain/media.dart';
import '../domain/media_repository.dart';
import 'catalog_controller.dart';

/// The id of the series tag named "Trending". Cached for the app lifetime so
/// each trending page does not re-resolve it.
final trendingSeriesTagIdProvider = FutureProvider<int>((ref) {
  ref.keepAlive();
  final repository = ref.watch(mediaRepositoryProvider);
  return repository.fetchTrendingSeriesTagId();
}, retry: (_, _) => null);

/// The id of the movie tag named "Trending". Cached for the app lifetime so
/// each trending page does not re-resolve it.
final trendingMovieTagIdProvider = FutureProvider<int>((ref) {
  ref.keepAlive();
  final repository = ref.watch(mediaRepositoryProvider);
  return repository.fetchTrendingMovieTagId();
}, retry: (_, _) => null);

final trendingProvider =
    AsyncNotifierProvider.family<TrendingController, TrendingState, MediaType>(
      TrendingController.new,
      retry: (_, _) => null,
    );

class TrendingState {
  const TrendingState(
    this.items, {
    this.nextPage,
    this.loadingMore = false,
    this.refreshing = false,
    this.loadMoreError,
  });

  final List<MediaSummary> items;
  final int? nextPage;
  final bool loadingMore;
  final bool refreshing;
  final Object? loadMoreError;
}

class TrendingController extends AsyncNotifier<TrendingState> {
  TrendingController(this.type);

  final MediaType type;
  var _generation = 0;

  @override
  Future<TrendingState> build() {
    _generation++;
    final repository = ref.watch(mediaRepositoryProvider);
    return _fetchFirstPage(repository);
  }

  Future<void> refresh() async {
    if (state.isLoading || state.value?.refreshing == true) return;

    final previous = state.value;
    final generation = ++_generation;
    final repository = ref.read(mediaRepositoryProvider);
    state = previous == null
        ? const AsyncLoading()
        : AsyncData(
            TrendingState(
              previous.items,
              nextPage: previous.nextPage,
              refreshing: true,
            ),
          );
    try {
      final result = await _fetchFirstPage(repository);
      if (_isCurrent(generation)) state = AsyncData(result);
    } catch (error, stackTrace) {
      if (!_isCurrent(generation)) return;
      state = previous == null
          ? AsyncError(error, stackTrace)
          : AsyncData(previous);
      rethrow;
    }
  }

  Future<void> loadMore({bool retry = false}) async {
    final current = state.value;
    final next = current?.nextPage;
    if (state.isLoading ||
        current == null ||
        next == null ||
        current.loadingMore ||
        current.refreshing ||
        (current.loadMoreError != null && !retry)) {
      return;
    }

    final generation = _generation;
    final repository = ref.read(mediaRepositoryProvider);
    state = AsyncData(
      TrendingState(
        current.items,
        nextPage: current.nextPage,
        loadingMore: true,
      ),
    );
    try {
      final page = await _fetchPage(repository, next);
      if (!_isCurrent(generation)) return;
      state = AsyncData(
        TrendingState(
          _merge(current.items, page.items),
          nextPage: _nextPage(page),
        ),
      );
    } catch (error) {
      if (!_isCurrent(generation)) return;
      state = AsyncData(
        TrendingState(
          current.items,
          nextPage: current.nextPage,
          loadMoreError: error,
        ),
      );
    }
  }

  bool _isCurrent(int generation) => ref.mounted && generation == _generation;

  Future<TrendingState> _fetchFirstPage(MediaRepository repository) async {
    final page = await _fetchPage(repository, 1);
    return TrendingState(
      _merge(const [], page.items),
      nextPage: _nextPage(page),
    );
  }

  Future<CatalogPage> _fetchPage(MediaRepository repository, int page) async {
    final isMovie = type == MediaType.movie;
    final tagProvider = isMovie
        ? trendingMovieTagIdProvider
        : trendingSeriesTagIdProvider;
    final int tagId;
    try {
      tagId = await ref.read(tagProvider.future);
    } catch (_) {
      ref.invalidate(tagProvider);
      rethrow;
    }
    final result = isMovie
        ? await repository.fetchTrendingMovies(tagId, page: page)
        : await repository.fetchTrendingSeries(tagId, page: page);
    if (result.currentPage != page) {
      throw const ApiFailure(ApiFailureKind.malformed);
    }
    return result;
  }

  int? _nextPage(CatalogPage page) {
    final link = Uri.tryParse(page.nextLink ?? '');
    final number = int.tryParse(link?.queryParameters['page'] ?? '');
    if (number == null || number <= page.currentPage) return null;
    return number;
  }

  List<MediaSummary> _merge(
    List<MediaSummary> previousItems,
    List<MediaSummary> incomingItems,
  ) {
    final seen = <MediaKey>{};
    return List.unmodifiable(
      [...previousItems, ...incomingItems].where((item) => seen.add(item.key)),
    );
  }
}
