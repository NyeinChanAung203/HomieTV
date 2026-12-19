import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:homietv/main.dart';
import 'package:homietv/core/errors/api_failure.dart';
import 'package:homietv/shared/media/domain/media.dart';
import 'package:homietv/shared/media/domain/media_repository.dart';
import 'package:homietv/shared/media/presentation/catalog_controller.dart';

void main() {
  testWidgets('Catalog tabs keep separate items and open the selected title', (
    tester,
  ) async {
    final repository = _CatalogRepository();
    repository.items[MediaType.movie] = [
      MediaSummary(
        key: (type: MediaType.movie, id: 7),
        title: 'Sample Movie',
        slug: 'sample-movie',
        poster: '',
        year: '2023',
        rating: '8.5',
        isAdult: false,
        resolution: '1080p',
        categories: [],
      ),
    ];
    repository.items[MediaType.series] = [
      MediaSummary(
        key: (type: MediaType.series, id: 7),
        title: 'Sample Series',
        slug: 'sample-series',
        poster: '',
        year: '2024–2025',
        rating: '7.0',
        isAdult: false,
        seasons: 1,
        categories: [],
      ),
    ];
    await tester.pumpWidget(_appWith(repository));
    expect(repository.requests, [(MediaType.movie, 1), (MediaType.series, 1)]);

    await tester.tap(find.widgetWithText(NavigationDestination, 'Movies'));
    await tester.pumpAndSettle();
    expect(find.text('Sample Movie'), findsOneWidget);
    expect(find.text('2023 · 1080p'), findsOneWidget);
    expect(find.text('★ 8.5'), findsOneWidget);
    expect(find.text('Sample Series'), findsNothing);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, 400));
    await tester.pumpAndSettle();
    expect(repository.requests, [
      (MediaType.movie, 1),
      (MediaType.series, 1),
      (MediaType.movie, 1),
    ]);
    expect(find.text('Sample Movie'), findsOneWidget);

    await tester.tap(find.widgetWithText(NavigationDestination, 'Series'));
    await tester.pumpAndSettle();
    expect(find.text('Sample Series'), findsOneWidget);
    expect(find.text('2024–2025 · 1 season'), findsOneWidget);
    expect(find.text('★ 7.0'), findsOneWidget);
    expect(find.text('Sample Movie'), findsNothing);
    expect(repository.requests, [
      (MediaType.movie, 1),
      (MediaType.series, 1),
      (MediaType.movie, 1),
    ]);

    await tester.tap(find.text('Sample Series'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'Sample Series'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Sample Series'), findsOneWidget);
  });

  testWidgets('A failed initial catalog request can be retried', (
    tester,
  ) async {
    final repository = _CatalogRepository()..offline = true;
    await tester.pumpWidget(_appWith(repository));
    await tester.tap(find.widgetWithText(NavigationDestination, 'Movies'));
    await tester.pumpAndSettle();

    expect(find.text('Network unavailable.'), findsOneWidget);
    repository.offline = false;
    await tester.tap(find.widgetWithText(FilledButton, 'Retry'));
    await tester.pumpAndSettle();

    expect(repository.requests, [
      (MediaType.movie, 1),
      (MediaType.series, 1),
      (MediaType.movie, 1),
    ]);
    expect(find.text('No movies available.'), findsOneWidget);
  });

  testWidgets('Scrolling near the end loads more and shows a footer retry', (
    tester,
  ) async {
    final repository = _CatalogRepository()
      ..items[MediaType.movie] = List.generate(6, _movie)
      ..movieNextItems = [_movie(6)]
      ..nextPageOffline = true;
    await tester.pumpWidget(_appWith(repository));
    await tester.tap(find.widgetWithText(NavigationDestination, 'Movies'));
    await tester.pumpAndSettle();

    expect(repository.requests, [(MediaType.movie, 1), (MediaType.series, 1)]);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -1100));
    await tester.pumpAndSettle();

    expect(repository.requests, [
      (MediaType.movie, 1),
      (MediaType.series, 1),
      (MediaType.movie, 2),
    ]);
    expect(find.text('Movie 5'), findsOneWidget);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -400));
    await tester.pumpAndSettle();
    repository.nextPageOffline = false;
    await tester.tap(find.widgetWithText(FilledButton, 'Retry'));
    await tester.pumpAndSettle();

    expect(repository.requests, [
      (MediaType.movie, 1),
      (MediaType.series, 1),
      (MediaType.movie, 2),
      (MediaType.movie, 2),
    ]);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -450));
    await tester.pumpAndSettle();
    expect(find.text('Movie 6'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Retry'), findsNothing);
  });

  testWidgets('Catalog filters show counts and apply independently by tab', (
    tester,
  ) async {
    final movies = [
      _movie(1, genre: 4, year: '2025'),
      _movie(2, genre: 9, year: '2025'),
      _movie(3, genre: 4),
    ];
    final repository = _CatalogRepository()
      ..items[MediaType.movie] = movies
      ..genreItems[(MediaType.movie, 4)] = [movies[0], movies[2]];
    await tester.pumpWidget(_appWith(repository));
    await tester.tap(find.widgetWithText(NavigationDestination, 'Movies'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();

    expect(find.text('Drama (12)'), findsOneWidget);
    expect(find.text('2025 (5)'), findsNothing);
    expect(find.text('Tag filtering is unavailable.'), findsNothing);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Drama (12)'));
    await tester.tap(find.widgetWithText(FilledButton, 'Apply'));
    await tester.pumpAndSettle();

    expect(find.text('Drama'), findsOneWidget);
    expect(find.text('Movie 1'), findsOneWidget);
    expect(find.text('Movie 2'), findsNothing);
    expect(find.text('Movie 3'), findsOneWidget);
    expect(repository.genreRequests, [(MediaType.movie, 4, 1)]);

    await tester.tap(find.widgetWithText(NavigationDestination, 'Series'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();
    expect(find.text('Comedy (8)'), findsOneWidget);
    expect(find.text('2025–2026 (3)'), findsNothing);
    expect(find.text('Drama (12)'), findsNothing);
    await tester.tap(find.byTooltip('Close filters'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(NavigationDestination, 'Movies'));
    await tester.pumpAndSettle();
    expect(find.text('Drama'), findsOneWidget);
    await tester.tap(find.byTooltip('Filters (active)'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Reset'));
    await tester.tap(find.widgetWithText(FilledButton, 'Apply'));
    await tester.pumpAndSettle();

    expect(find.text('Drama'), findsNothing);
    expect(find.text('Movie 2'), findsOneWidget);
    expect(repository.requests, [(MediaType.movie, 1), (MediaType.series, 1)]);
  });

  testWidgets('A genre filter loads its own paginated results', (tester) async {
    final repository = _CatalogRepository()
      ..items[MediaType.movie] = [_movie(9, genre: 9)]
      ..genreItems[(MediaType.movie, 4)] = List.generate(
        6,
        (index) => _movie(index + 1, genre: 4),
      )
      ..genreNextItems[(MediaType.movie, 4)] = [_movie(7, genre: 4)];
    await tester.pumpWidget(_appWith(repository));
    await tester.tap(find.widgetWithText(NavigationDestination, 'Movies'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Drama (12)'));
    await tester.tap(find.widgetWithText(FilledButton, 'Apply'));
    await tester.pumpAndSettle();

    expect(find.text('Movie 1'), findsOneWidget);
    expect(find.text('Movie 9'), findsNothing);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -1100));
    await tester.pumpAndSettle();

    expect(repository.genreRequests, [
      (MediaType.movie, 4, 1),
      (MediaType.movie, 4, 2),
    ]);
    expect(find.text('Movie 7'), findsOneWidget);
  });

  testWidgets('Search, details, and trending return to the selected tab', (
    tester,
  ) async {
    await tester.pumpWidget(_appWith(_CatalogRepository()));
    expect(
      find.byWidgetPredicate(
        (widget) => widget is Image && widget.semanticLabel == 'HomieTV',
      ),
      findsOneWidget,
    );

    await tester.tap(find.widgetWithText(NavigationDestination, 'Movies'));
    await tester.pumpAndSettle();
    expect(find.text('No movies available.'), findsOneWidget);

    await tester.tap(find.byTooltip('Search'));
    await tester.pumpAndSettle();
    expect(find.text('No catalog titles loaded.'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(NavigationBar));
    final router = GoRouter.of(context);
    router.pushNamed<void>(
      'details',
      pathParameters: {'type': 'movie', 'id': '42'},
      extra: MediaSummary(
        key: (type: MediaType.movie, id: 42),
        title: 'Example Movie',
        slug: 'example-movie',
        poster: '',
        year: '2026',
        rating: '7.5',
        isAdult: false,
        categories: [],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Example Movie'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    router.pushNamed<void>('trending', pathParameters: {'type': 'movies'});
    await tester.pumpAndSettle();
    expect(find.text('Trending Movies'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      1,
    );
    expect(find.text('No movies available.'), findsOneWidget);
  });

  testWidgets('Home sections fail and retry independently', (tester) async {
    tester.view.physicalSize = const Size(400, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final repository = _CatalogRepository()
      ..items[MediaType.movie] = [_summary(MediaType.movie, 1, 'Loaded Movie')]
      ..items[MediaType.series] = [
        _summary(MediaType.series, 2, 'Loaded Series'),
      ]
      ..trending[MediaType.movie] = [
        _summary(
          MediaType.movie,
          3,
          'Popular Movie',
          poster: 'https://example.com/popular-movie.jpg',
        ),
      ]
      ..trending[MediaType.series] = [
        _summary(
          MediaType.series,
          4,
          'Popular Series',
          poster: 'https://example.com/popular-series.jpg',
        ),
      ]
      ..offlineTrending.add(MediaType.movie)
      ..offlineCatalogs.add(MediaType.series);

    await tester.pumpWidget(_appWith(repository));
    await tester.pumpAndSettle();

    expect(find.text('Popular Series'), findsWidgets);
    expect(find.text('Loaded Movie'), findsWidgets);
    expect(find.text('Loaded Series'), findsNothing);
    expect(find.text('Network unavailable.'), findsNWidgets(2));
    expect(find.widgetWithText(FilledButton, 'Retry'), findsNWidgets(2));

    repository.offlineTrending.remove(MediaType.movie);
    await tester.tap(find.widgetWithText(FilledButton, 'Retry').first);
    await tester.pumpAndSettle();

    expect(find.text('Popular Movie'), findsWidgets);
    expect(find.text('Network unavailable.'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Retry'), findsOneWidget);

    repository.offlineCatalogs.remove(MediaType.series);
    await tester.tap(find.widgetWithText(FilledButton, 'Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Loaded Series'), findsWidgets);
    expect(find.text('Network unavailable.'), findsNothing);
    expect(find.widgetWithText(FilledButton, 'Retry'), findsNothing);
  });

  testWidgets('Search handles empty query, clearing, and no matches', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final repository = _CatalogRepository()
      ..items[MediaType.movie] = [_summary(MediaType.movie, 1, 'Alpha Movie')]
      ..items[MediaType.series] = [
        _summary(MediaType.series, 2, 'Beta Series'),
      ];
    await tester.pumpWidget(_appWith(repository));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Search'));
    await tester.pumpAndSettle();
    expect(
      find.text('Searches Movies and Series loaded in this session.'),
      findsOneWidget,
    );
    expect(
      find.text('Type a title to search loaded Movies and Series.'),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextField), 'alpha');
    await tester.pumpAndSettle();
    expect(find.text('Alpha Movie'), findsOneWidget);
    expect(find.text('Beta Series'), findsNothing);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(
      find.text('Type a title to search loaded Movies and Series.'),
      findsOneWidget,
    );
    expect(find.text('Alpha Movie'), findsNothing);

    await tester.enterText(find.byType(TextField), 'gamma');
    await tester.pumpAndSettle();
    expect(find.text('No loaded titles match “gamma”.'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Clear search'));
    await tester.pumpAndSettle();
    expect(
      find.text('Type a title to search loaded Movies and Series.'),
      findsOneWidget,
    );
  });

  testWidgets('Phone and tablet layouts support large text and 48px targets', (
    tester,
  ) async {
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    for (final (size, columns) in [
      (const Size(360, 800), 2),
      (const Size(720, 1000), 3),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      final repository = _CatalogRepository()
        ..items[MediaType.movie] = [
          _summary(MediaType.movie, 1, 'Scaled Movie'),
        ]
        ..items[MediaType.series] = [
          _summary(MediaType.series, 2, 'Scaled Series'),
        ]
        ..trending[MediaType.movie] = [
          _summary(
            MediaType.movie,
            3,
            'Scaled Feature',
            poster: 'https://example.com/scaled-feature.jpg',
          ),
        ];
      await tester.pumpWidget(_appWith(repository));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      final searchSize = tester.getSize(find.byTooltip('Search'));
      expect(searchSize.width, greaterThanOrEqualTo(48));
      expect(searchSize.height, greaterThanOrEqualTo(48));
      final detailsButton = tester.getSize(
        find.widgetWithText(FilledButton, 'View details'),
      );
      expect(detailsButton.height, greaterThanOrEqualTo(48));
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final seeAll = tester.getSize(
        find.widgetWithText(TextButton, 'See all').first,
      );
      expect(seeAll.height, greaterThanOrEqualTo(48));

      await tester.tap(find.widgetWithText(NavigationDestination, 'Movies'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final grid = tester.widget<SliverGrid>(find.byType(SliverGrid));
      final delegate =
          grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
      expect(delegate.crossAxisCount, columns);

      await tester.tap(find.text('Scaled Movie'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final watchlistButton = tester.getSize(
        find.widgetWithText(FilledButton, 'Add to Watchlist'),
      );
      expect(watchlistButton.height, greaterThanOrEqualTo(48));
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
    }
  });
}

MediaSummary _summary(
  MediaType type,
  int id,
  String title, {
  String poster = '',
}) => MediaSummary(
  key: (type: type, id: id),
  title: title,
  slug: 'summary-$id',
  poster: poster,
  year: '2026',
  rating: '8.5',
  isAdult: false,
  categories: const [],
);

MediaSummary _movie(int id, {int? genre, String year = '2026'}) => MediaSummary(
  key: (type: MediaType.movie, id: id),
  title: 'Movie $id',
  slug: 'movie-$id',
  poster: '',
  year: year,
  rating: '8',
  isAdult: false,
  categories: [
    if (genre != null) (id: genre, tmdbGenreId: genre, name: 'Genre $genre'),
  ],
);

Widget _appWith(MediaRepository repository) => ProviderScope(
  overrides: [mediaRepositoryProvider.overrideWithValue(repository)],
  child: const MyApp(),
);

class _CatalogRepository implements MediaRepository {
  final items = <MediaType, List<MediaSummary>>{};
  final trending = <MediaType, List<MediaSummary>>{};
  final genreItems = <(MediaType, int), List<MediaSummary>>{};
  final genreNextItems = <(MediaType, int), List<MediaSummary>>{};
  final requests = <(MediaType, int)>[];
  final genreRequests = <(MediaType, int, int)>[];
  final offlineTrending = <MediaType>{};
  final offlineCatalogs = <MediaType>{};
  bool offline = false;
  bool nextPageOffline = false;
  List<MediaSummary> movieNextItems = const [];

  @override
  Future<CatalogPage> fetchCatalog(MediaType type, {int page = 1}) async {
    requests.add((type, page));
    if (offline ||
        offlineCatalogs.contains(type) ||
        (page == 2 && nextPageOffline)) {
      throw const ApiFailure(ApiFailureKind.offline);
    }
    final hasNext = type == MediaType.movie && movieNextItems.isNotEmpty;
    final results = page == 2 ? movieNextItems : items[type] ?? const [];
    return CatalogPage(
      items: results,
      nextLink: page == 1 && hasNext
          ? 'https://admin.homietv.com/fweb/movies?page=2'
          : null,
      previousLink: null,
      currentPage: page,
      lastPage: hasNext ? 2 : 1,
      total: results.length,
    );
  }

  @override
  Future<CatalogPage> fetchCatalogByGenre(
    MediaType type,
    int genreId, {
    int page = 1,
  }) async {
    genreRequests.add((type, genreId, page));
    if (offline || offlineCatalogs.contains(type)) {
      throw const ApiFailure(ApiFailureKind.offline);
    }
    final key = (type, genreId);
    final nextItems = genreNextItems[key] ?? const [];
    final hasNext = nextItems.isNotEmpty;
    final results = page == 2 ? nextItems : genreItems[key] ?? const [];
    return CatalogPage(
      items: results,
      nextLink: page == 1 && hasNext
          ? 'https://admin.homietv.com/fweb/movie-genres/$genreId?page=2'
          : null,
      previousLink: null,
      currentPage: page,
      lastPage: hasNext ? 2 : 1,
      total: results.length,
    );
  }

  @override
  Future<TrendingPage> fetchTrending(MediaType type) async {
    if (offline || offlineTrending.contains(type)) {
      throw const ApiFailure(ApiFailureKind.offline);
    }
    return TrendingPage(items: trending[type] ?? const [], hasNext: false);
  }

  @override
  Future<int> fetchTrendingSeriesTagId() async => 7;

  @override
  Future<CatalogPage> fetchTrendingSeries(int tagId, {int page = 1}) async {
    if (offline || offlineTrending.contains(MediaType.series)) {
      throw const ApiFailure(ApiFailureKind.offline);
    }
    final items = trending[MediaType.series] ?? const [];
    return CatalogPage(
      items: items,
      nextLink: null,
      previousLink: null,
      currentPage: page,
      lastPage: 1,
      total: items.length,
    );
  }

  @override
  Future<List<NamedMediaFilter>> fetchGenres(MediaType type) async => [
    if (type == MediaType.movie)
      (id: 4, name: 'Drama', count: 12)
    else
      (id: 4, name: 'Comedy', count: 8),
  ];

  @override
  Future<List<MediaYearFilter>> fetchYears(MediaType type) async => [
    if (type == MediaType.movie)
      (year: '2025', count: 5)
    else
      (year: '2025–2026', count: 3),
  ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
