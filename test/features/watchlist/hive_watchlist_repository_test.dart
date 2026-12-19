import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:homietv/features/watchlist/data/hive_watchlist_repository.dart';
import 'package:homietv/features/watchlist/presentation/watchlist_controller.dart';
import 'package:homietv/shared/media/domain/media.dart';

void main() {
  late Directory directory;

  setUp(() async {
    directory = Directory.systemTemp.createTempSync('homietv_watchlist_');
    Hive.init(directory.path);
  });

  tearDown(() async {
    await Hive.close();
    if (directory.existsSync()) {
      directory.deleteSync(recursive: true);
    }
  });

  test(
    'reloads a movie and series sharing the same numeric id after reopening',
    () async {
      final movie = _summary(
        MediaType.movie,
        7,
        'Same Id Movie',
        resolution: '1080p',
      );
      final series = _summary(
        MediaType.series,
        7,
        'Same Id Series',
        seasons: 2,
      );

      final firstBox = await Hive.openBox<String>(watchlistBoxName);
      final firstRepository = HiveWatchlistRepository(firstBox);
      await firstRepository.add(movie);
      await firstRepository.add(series);
      expect(firstBox.keys, containsAll(['movie:7', 'series:7']));
      await firstBox.close();

      final reopenedBox = await Hive.openBox<String>(watchlistBoxName);
      final container = ProviderContainer(
        overrides: [watchlistBoxProvider.overrideWithValue(reopenedBox)],
      );
      addTearDown(container.dispose);

      final loaded = await container.read(watchlistProvider.future);
      expect(loaded.map((item) => item.key), [movie.key, series.key]);
      expect(loaded.first.title, 'Same Id Movie');
      expect(loaded.first.resolution, '1080p');
      expect(loaded.last.title, 'Same Id Series');
      expect(loaded.last.seasons, 2);
      expect(loaded.last.categories.single.name, 'Drama');

      await container.read(watchlistProvider.notifier).remove(movie.key);
      final remaining = container.read(watchlistProvider).requireValue;
      expect(remaining.map((item) => item.key), [series.key]);
      expect(reopenedBox.keys, ['series:7']);
    },
  );

  test('skips malformed saved summaries instead of failing startup', () async {
    final box = await Hive.openBox<String>(watchlistBoxName);
    await box.put('movie:1', 'not valid json');
    await box.put('movie:2', '{"type":"unknown","id":2}');
    await HiveWatchlistRepository(
      box,
    ).add(_summary(MediaType.movie, 3, 'Kept'));

    final loaded = await HiveWatchlistRepository(box).load();
    expect(loaded.map((item) => item.key), [(type: MediaType.movie, id: 3)]);
  });
}

MediaSummary _summary(
  MediaType type,
  int id,
  String title, {
  String? resolution,
  int? seasons,
}) => MediaSummary(
  key: (type: type, id: id),
  title: title,
  slug: 'summary-$id',
  poster: '',
  year: '2026',
  rating: '8.5',
  isAdult: false,
  resolution: resolution,
  seasons: seasons,
  categories: const [(id: 1, tmdbGenreId: 18, name: 'Drama')],
);
