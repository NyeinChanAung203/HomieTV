import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homietv/core/errors/api_failure.dart';
import 'package:homietv/features/media_details/presentation/media_details_screen.dart';
import 'package:homietv/shared/media/domain/media.dart';
import 'package:homietv/shared/media/domain/media_repository.dart';
import 'package:homietv/shared/media/presentation/catalog_controller.dart';

void main() {
  testWidgets('Movie metadata fits a narrow layout with large text', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final summary = MediaSummary(
      key: (type: MediaType.movie, id: 12),
      title: 'Example Movie',
      slug: 'example-movie',
      poster: '',
      year: '2026',
      rating: '8.0',
      isAdult: false,
      categories: [],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          mediaDetailProvider.overrideWith((ref, request) async {
            expect(request.slug, summary.slug);
            expect(request.key, summary.key);
            return MediaDetail(
              summary: summary,
              overview: 'Movie overview',
              runtime: '117',
              backdrop: 'invalid',
              cast: const [
                (name: 'Actor', image: 'https://example.invalid/w200null'),
              ],
            );
          }),
        ],
        child: MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(2)),
            child: MediaDetailsScreen(media: summary),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('117 min'), findsOneWidget);
    expect(find.text('Movie overview'), findsOneWidget);
    expect(find.text('Actor'), findsOneWidget);
    expect(find.text('Episodes'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Series details support offline retry and season selection', (
    tester,
  ) async {
    final summary = MediaSummary(
      key: (type: MediaType.series, id: 42),
      title: 'Example Series',
      slug: 'example-series',
      poster: '',
      year: '2026',
      rating: '8.0',
      isAdult: false,
      categories: [],
    );
    final repository = _Repository(summary);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [mediaRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(home: MediaDetailsScreen(media: summary)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Example Series'), findsOneWidget);
    await tester.ensureVisible(find.text('Add to Watchlist'));
    await tester.tap(find.text('Add to Watchlist'));
    await tester.pumpAndSettle();
    expect(find.text('Remove from Watchlist'), findsOneWidget);

    await tester.ensureVisible(find.text('Retry'));
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(repository.slugs, ['example-series', 'example-series']);
    expect(find.text('Series overview'), findsOneWidget);
    expect(find.text('1. Pilot'), findsOneWidget);

    final selector = find.byType(DropdownButtonFormField<int>);
    await tester.ensureVisible(selector);
    await tester.tap(selector);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Season 2').last);
    await tester.pumpAndSettle();
    expect(find.text('1. Pilot'), findsNothing);
    expect(find.text('No episodes listed.'), findsOneWidget);
  });
}

class _Repository implements MediaRepository {
  _Repository(this.summary);

  final MediaSummary summary;
  final slugs = <String>[];

  @override
  Future<MediaDetail> fetchDetails(MediaKey key, String slug) async {
    expect(key, summary.key);
    slugs.add(slug);
    if (slugs.length == 1) throw const ApiFailure(ApiFailureKind.offline);
    return MediaDetail(
      summary: summary,
      overview: 'Series overview',
      seasons: const [
        (
          name: 'Season 1',
          episodes: [
            (
              number: 1,
              name: 'Pilot',
              poster: null,
              airDate: null,
              runtime: null,
              downloads: [],
            ),
          ],
        ),
        (name: 'Season 2', episodes: []),
      ],
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
