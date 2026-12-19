import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homietv/core/errors/api_failure.dart';
import 'package:homietv/shared/media/domain/media.dart';
import 'package:homietv/shared/media/domain/media_repository.dart';
import 'package:homietv/shared/media/presentation/catalog_controller.dart';

final _provider = catalogProvider(catalogQuery(MediaType.movie));

void main() {
  test(
    'coalesces load-more, deduplicates cards, and stops on repeated page',
    () async {
      final trailingPage = Completer<CatalogPage>();
      final repository = _Repository([
        () async => _page(1, [1, 1], next: 2),
        () => trailingPage.future,
      ]);
      final container = _container(repository);
      await container.read(_provider.future);
      final controller = container.read(_provider.notifier);

      final pending = controller.loadMore();
      await controller.loadMore();
      expect(repository.requests, [1, 2]);
      expect(container.read(_provider).requireValue.loadingMore, isTrue);

      trailingPage.complete(_page(2, [1, 2, 2], next: 2));
      await pending;
      await controller.loadMore();

      expect(_ids(container), [1, 2]);
      expect(repository.requests, [1, 2]);
    },
  );

  test('retains cards after page errors and retries on request', () async {
    final repository = _Repository([
      () async => _page(1, [1], next: 2),
      () async => throw const ApiFailure(ApiFailureKind.offline),
      () async => _page(2, [2]),
    ]);
    final container = _container(repository);
    await container.read(_provider.future);
    final controller = container.read(_provider.notifier);

    await controller.loadMore();
    expect(_ids(container), [1]);
    expect(
      container.read(_provider).requireValue.loadMoreError,
      isA<ApiFailure>(),
    );
    await controller.loadMore();
    expect(repository.requests, [1, 2]);

    await controller.loadMore(retry: true);
    await controller.loadMore();
    expect(_ids(container), [1, 2]);
    expect(container.read(_provider).requireValue.loadMoreError, isNull);
    expect(repository.requests, [1, 2, 2]);
  });

  test('refresh discards a pending page and replaces the catalog', () async {
    final oldPage = Completer<CatalogPage>();
    final repository = _Repository([
      () async => _page(1, [1], next: 2),
      () => oldPage.future,
      () async => _page(1, [3]),
    ]);
    final container = _container(repository);
    await container.read(_provider.future);
    final controller = container.read(_provider.notifier);

    final pending = controller.loadMore();
    await controller.refresh();
    oldPage.complete(_page(2, [2]));
    await pending;

    expect(_ids(container), [3]);
    expect(repository.requests, [1, 2, 1]);
  });

  test('stops loading more when the next link is null', () async {
    final repository = _Repository([
      () async => _page(1, [1, 2]),
    ]);
    final container = _container(repository);
    await container.read(_provider.future);
    final controller = container.read(_provider.notifier);

    await controller.loadMore();
    await controller.loadMore();

    expect(_ids(container), [1, 2]);
    expect(repository.requests, [1]);
  });
}

ProviderContainer _container(_Repository repository) {
  final container = ProviderContainer(
    overrides: [mediaRepositoryProvider.overrideWithValue(repository)],
  );
  addTearDown(container.dispose);
  return container;
}

Iterable<int> _ids(ProviderContainer container) => container
    .read(_provider)
    .requireValue
    .page
    .items
    .map((item) => item.key.id);

CatalogPage _page(int page, List<int> ids, {int? next}) => CatalogPage(
  items: ids.map(
    (id) => MediaSummary(
      key: (type: MediaType.movie, id: id),
      title: 'Movie $id',
      slug: 'movie-$id',
      poster: '',
      year: '2026',
      rating: '5',
      isAdult: false,
      categories: [],
    ),
  ),
  nextLink: next == null
      ? null
      : 'https://admin.homietv.com/fweb/movies?page=$next',
  previousLink: null,
  currentPage: page,
  lastPage: 2,
  total: 2,
);

class _Repository implements MediaRepository {
  _Repository(this.responses);

  final List<Future<CatalogPage> Function()> responses;
  final requests = <int>[];

  @override
  Future<CatalogPage> fetchCatalog(MediaType type, {int page = 1}) {
    requests.add(page);
    return responses[requests.length - 1]();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
