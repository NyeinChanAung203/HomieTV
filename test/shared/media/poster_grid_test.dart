import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homietv/core/theme/app_theme.dart';
import 'package:homietv/shared/media/domain/media.dart';
import 'package:homietv/shared/media/presentation/poster_grid.dart';

void main() {
  testWidgets('Poster grid adapts to width and large text', (tester) async {
    final items = List.generate(
      3,
      (index) => MediaSummary(
        key: (type: MediaType.movie, id: index),
        title: 'Example movie with a long title',
        slug: 'example-movie',
        poster: '',
        year: '2026',
        rating: '7.5',
        isAdult: false,
        categories: [],
      ),
    );
    for (final (width, columns) in [(360.0, 2), (720.0, 3)]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildAppTheme(),
          home: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: width,
                child: MediaQuery(
                  data: const MediaQueryData(textScaler: TextScaler.linear(2)),
                  child: PosterGrid(items: items, onSelected: (_) {}),
                ),
              ),
            ),
          ),
        ),
      );
      final grid = tester.widget<SliverGrid>(find.byType(SliverGrid));
      final delegate =
          grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
      expect(delegate.crossAxisCount, columns);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('Loading grid renders without layout exceptions', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: const Scaffold(body: PosterGrid.loading()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);
  });
}
