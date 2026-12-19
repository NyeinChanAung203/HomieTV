import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';

import '../../../shared/media/domain/media.dart';
import '../data/hive_watchlist_repository.dart';
import '../domain/watchlist_repository.dart';

final watchlistBoxProvider = Provider<Box<String>?>((ref) => null);

final watchlistRepositoryProvider = Provider<WatchlistRepository>((ref) {
  final box = ref.watch(watchlistBoxProvider);
  return box == null
      ? InMemoryWatchlistRepository()
      : HiveWatchlistRepository(box);
});

final watchlistProvider =
    AsyncNotifierProvider<WatchlistController, List<MediaSummary>>(
      WatchlistController.new,
      retry: (_, _) => null,
    );

class WatchlistController extends AsyncNotifier<List<MediaSummary>> {
  @override
  Future<List<MediaSummary>> build() async {
    final repository = ref.watch(watchlistRepositoryProvider);
    final items = await repository.load();
    return List.unmodifiable(items);
  }

  Future<void> add(MediaSummary media) async {
    final current = state.value ?? const <MediaSummary>[];
    if (current.any((item) => item.key == media.key)) return;

    final repository = ref.read(watchlistRepositoryProvider);
    await repository.add(media);
    if (!ref.mounted) return;

    final latest = state.value ?? const <MediaSummary>[];
    if (latest.any((item) => item.key == media.key)) return;
    state = AsyncData(List.unmodifiable([...latest, media]));
  }

  Future<void> remove(MediaKey key) async {
    final repository = ref.read(watchlistRepositoryProvider);
    await repository.remove(key);
    if (!ref.mounted) return;

    final latest = state.value;
    if (latest == null) return;
    state = AsyncData(
      List.unmodifiable(latest.where((item) => item.key != key)),
    );
  }
}
