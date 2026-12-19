import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/api_failure.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/content_status.dart';
import '../../../shared/media/presentation/media_navigation.dart';
import '../../../shared/media/presentation/poster_grid.dart';
import 'search_controller.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _field = TextEditingController();
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    _field.dispose();
    super.dispose();
  }

  MediaSearchController get _search =>
      ref.read(searchControllerProvider.notifier);

  void _onScroll() {
    if (!_scroll.hasClients) return;
    if (_scroll.position.extentAfter < 320) _search.loadMore();
  }

  void _clear() {
    _field.clear();
    _search.clear();
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  static String _failureMessage(Object error) => switch (error) {
    ApiFailure(kind: ApiFailureKind.offline) => 'Network unavailable.',
    _ => 'Couldn’t search titles.',
  };

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchControllerProvider);

    final Widget body;
    if (!state.hasQuery) {
      body = _status(const ContentStatus(message: 'Search Movies and Series.'));
    } else if (state.loading) {
      body = const PosterGrid.loading();
    } else if (state.error case final Object error) {
      body = _status(
        ContentStatus.retry(
          message: _failureMessage(error),
          onRetry: _search.retry,
        ),
      );
    } else if (state.isEmptyResult) {
      body = _status(
        ContentStatus(
          message: 'No Movies or Series match “${state.keyword}”.',
          actionLabel: 'Clear search',
          onAction: _clear,
        ),
      );
    } else {
      final Widget? footer = switch (state) {
        SearchState(loadingMore: true) => const Padding(
          padding: EdgeInsets.all(16),
          child: Center(
            child: CircularProgressIndicator(
              semanticsLabel: 'Loading more results',
            ),
          ),
        ),
        SearchState(loadMoreError: final Object error) => ContentStatus.retry(
          message: _failureMessage(error),
          onRetry: _search.retry,
        ),
        _ => null,
      };
      body = PosterGrid(
        controller: _scroll,
        items: state.items,
        footer: footer,
        onSelected: (media) => openMediaDetails(context, media),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: TextField(
                controller: _field,
                onChanged: _search.keywordChanged,
                onSubmitted: _search.submit,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search loaded titles',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _field,
                    builder: (context, value, _) => value.text.isEmpty
                        ? const SizedBox.shrink()
                        : IconButton(
                            tooltip: 'Clear search',
                            onPressed: _clear,
                            icon: const Icon(Icons.clear),
                          ),
                  ),
                  filled: true,
                  fillColor: appSurface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(
                'Searches Movies and Series loaded in this session.',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: appSecondaryText),
              ),
            ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }

  Widget _status(Widget child) => CustomScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
  );
}
