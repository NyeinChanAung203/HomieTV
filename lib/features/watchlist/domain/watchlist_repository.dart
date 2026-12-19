import '../../../shared/media/domain/media.dart';

String watchlistKey(MediaKey key) => '${key.type.name}:${key.id}';

abstract interface class WatchlistRepository {
  Future<List<MediaSummary>> load();
  Future<void> add(MediaSummary media);
  Future<void> remove(MediaKey key);
}
