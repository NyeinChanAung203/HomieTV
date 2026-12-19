import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/api_failure.dart';

import '../data/api_media_repository.dart';
import '../data/media_api_client.dart';
import '../domain/media.dart';
import '../domain/media_repository.dart';

final mediaRepositoryProvider = Provider<MediaRepository>((ref) {
  final client = MediaApiClient();
  ref.onDispose(client.close);
  return ApiMediaRepository(client);
});

typedef CatalogQuery = ({MediaType type, int? genreId});

CatalogQuery catalogQuery(MediaType type, {int? genreId}) =>
    (type: type, genreId: genreId);

final catalogProvider =
    AsyncNotifierProvider.family<CatalogController, CatalogState, CatalogQuery>(
      CatalogController.new,
      retry: (_, _) => null,
    );

class CatalogState {
  const CatalogState(
    this.page, {
    this.loadingMore = false,
    this.refreshing = false,
    this.loadMoreError,
  });

  final CatalogPage page;
  final bool loadingMore;
  final bool refreshing;
  final Object? loadMoreError;

  int? get nextPage {
    final link = Uri.tryParse(page.nextLink ?? '');
    final number = int.tryParse(link?.queryParameters['page'] ?? '');
    if (number == null || number <= page.currentPage) return null;
    return number;
  }
}

class CatalogController extends AsyncNotifier<CatalogState> {
  CatalogController(this.query);

  final CatalogQuery query;
  var _generation = 0;

  MediaType get type => query.type;

  @override
  Future<CatalogState> build() {
    _generation++;
    final repository = ref.watch(mediaRepositoryProvider);
    return _fetchFirstPage(repository);
  }

  Future<void> refresh() async {
    final previous = state.value;
    if (state.isLoading || previous?.refreshing == true) return;
    final generation = ++_generation;
    final repository = ref.read(mediaRepositoryProvider);
    state = previous == null
        ? const AsyncLoading()
        : AsyncData(CatalogState(previous.page, refreshing: true));
    try {
      final result = await _fetchFirstPage(repository);
      if (_isCurrent(generation)) state = AsyncData(result);
    } catch (error, stackTrace) {
      if (!_isCurrent(generation)) return;
      state = previous == null
          ? AsyncError(error, stackTrace)
          : AsyncData(CatalogState(previous.page));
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
    state = AsyncData(CatalogState(current.page, loadingMore: true));
    try {
      final page = await _fetchPage(repository, next);
      if (!_isCurrent(generation)) return;
      if (page.currentPage != next) {
        throw const ApiFailure(ApiFailureKind.malformed);
      }
      state = AsyncData(CatalogState(_merge(page, current.page.items)));
    } catch (error) {
      if (!_isCurrent(generation)) return;
      state = AsyncData(CatalogState(current.page, loadMoreError: error));
    }
  }

  bool _isCurrent(int generation) => ref.mounted && generation == _generation;

  Future<CatalogState> _fetchFirstPage(MediaRepository repository) async {
    final page = await _fetchPage(repository, 1);
    return CatalogState(_merge(page, const []));
  }

  Future<CatalogPage> _fetchPage(MediaRepository repository, int page) {
    final genreId = query.genreId;
    return genreId == null
        ? repository.fetchCatalog(query.type, page: page)
        : repository.fetchCatalogByGenre(query.type, genreId, page: page);
  }

  CatalogPage _merge(CatalogPage page, List<MediaSummary> previousItems) {
    final seen = <MediaKey>{};
    return CatalogPage(
      items: [
        ...previousItems,
        ...page.items,
      ].where((item) => seen.add(item.key)),
      nextLink: page.nextLink,
      previousLink: page.previousLink,
      currentPage: page.currentPage,
      lastPage: page.lastPage,
      total: page.total,
    );
  }
}
