import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/media/domain/media.dart';
import '../../../shared/media/presentation/catalog_controller.dart';

final searchControllerProvider =
    NotifierProvider<MediaSearchController, SearchState>(
      MediaSearchController.new,
    );

const searchDebounce = Duration(milliseconds: 500);

class SearchState {
  const SearchState({
    this.keyword = '',
    this.items = const [],
    this.loading = false,
    this.error,
    this.nextPage,
    this.loadingMore = false,
    this.loadMoreError,
  });

  /// Trimmed keyword of the active request; empty means no request was made.
  final String keyword;
  final List<MediaSummary> items;
  final bool loading;
  final Object? error;
  final int? nextPage;
  final bool loadingMore;
  final Object? loadMoreError;

  bool get hasQuery => keyword.isNotEmpty;

  bool get isEmptyResult =>
      hasQuery && !loading && error == null && items.isEmpty;

  SearchState copyWith({
    List<MediaSummary>? items,
    bool? loading,
    int? nextPage,
    bool? loadingMore,
    Object? loadMoreError,
    bool clearLoadMoreError = false,
  }) => SearchState(
    keyword: keyword,
    items: items ?? this.items,
    loading: loading ?? this.loading,
    error: error,
    nextPage: nextPage ?? this.nextPage,
    loadingMore: loadingMore ?? this.loadingMore,
    loadMoreError: clearLoadMoreError
        ? null
        : loadMoreError ?? this.loadMoreError,
  );
}

class MediaSearchController extends Notifier<SearchState> {
  Timer? _debounce;
  var _generation = 0;

  @override
  SearchState build() {
    ref.onDispose(() => _debounce?.cancel());
    return const SearchState();
  }

  void keywordChanged(String value) {
    final keyword = value.trim();
    _debounce?.cancel();
    if (keyword.isEmpty) {
      clear();
      return;
    }
    if (keyword == state.keyword) return;
    _debounce = Timer(searchDebounce, () => _start(keyword));
  }

  /// Starts a new search immediately, bypassing the debounce.
  void submit([String? value]) {
    _debounce?.cancel();
    final keyword = (value ?? state.keyword).trim();
    if (keyword.isEmpty) {
      clear();
      return;
    }
    if (keyword == state.keyword) return;
    _start(keyword);
  }

  /// Returns the screen to its initial prompt without a request.
  void clear() {
    _debounce?.cancel();
    _generation++;
    state = const SearchState();
  }

  Future<void> loadMore() async {
    final current = state;
    final next = current.nextPage;
    if (current.loading ||
        current.loadingMore ||
        current.loadMoreError != null ||
        next == null) {
      return;
    }
    state = current.copyWith(loadingMore: true, clearLoadMoreError: true);
    final page = await _fetch(current.keyword, next, _generation);
    if (page == null) return;
    if (page.error != null) {
      state = current.copyWith(loadMoreError: page.error, nextPage: next);
      return;
    }
    final seen = <MediaKey>{...current.items.map((item) => item.key)};
    state = current.copyWith(
      items: List.unmodifiable([
        ...current.items,
        ...page.value!.items.where((item) => seen.add(item.key)),
      ]),
      nextPage: page.value!.nextPage,
      loadingMore: false,
    );
  }

  /// Retries the failed request, keeping the active keyword.
  Future<void> retry() async {
    final current = state;
    if (current.loadMoreError != null) {
      state = current.copyWith(clearLoadMoreError: true);
      return loadMore();
    }
    if (current.error != null) _start(current.keyword);
  }

  void _start(String keyword) {
    _debounce?.cancel();
    final generation = ++_generation;
    state = SearchState(keyword: keyword, loading: true);
    _loadFirstPage(keyword, generation);
  }

  Future<void> _loadFirstPage(String keyword, int generation) async {
    final page = await _fetch(keyword, 1, generation);
    if (page == null) return;
    state = page.error != null
        ? SearchState(keyword: keyword, error: page.error)
        : SearchState(
            keyword: keyword,
            items: page.value!.items,
            nextPage: page.value!.nextPage,
          );
  }

  /// Returns null when the response was superseded or the keyword changed.
  Future<({SearchPage? value, Object? error})?> _fetch(
    String keyword,
    int page,
    int generation,
  ) async {
    try {
      final result = await ref
          .read(mediaRepositoryProvider)
          .searchMedia(keyword, page: page);
      if (!_isCurrent(generation, keyword)) return null;
      return (value: result, error: null);
    } catch (error) {
      if (!_isCurrent(generation, keyword)) return null;
      return (value: null, error: error);
    }
  }

  bool _isCurrent(int generation, String keyword) =>
      ref.mounted && generation == _generation && keyword == state.keyword;
}
