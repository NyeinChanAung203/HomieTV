import 'dart:convert';

import 'package:hive_ce/hive.dart';

import '../../../shared/media/domain/media.dart';
import '../domain/watchlist_repository.dart';

const watchlistBoxName = 'watchlist';

String encodeWatchlistMedia(MediaSummary media) => jsonEncode({
  'id': media.key.id,
  'type': media.key.type.name,
  'title': media.title,
  'slug': media.slug,
  'poster': media.poster,
  'year': media.year,
  'rating': media.rating,
  'isAdult': media.isAdult,
  'categories': [
    for (final category in media.categories)
      {
        'id': category.id,
        'tmdbGenreId': category.tmdbGenreId,
        'name': category.name,
      },
  ],
  'resolution': media.resolution,
  'seasons': media.seasons,
});

MediaSummary? decodeWatchlistMedia(String raw) {
  try {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final type = switch (json['type']) {
      'movie' => MediaType.movie,
      'series' => MediaType.series,
      _ => null,
    };
    if (type == null) return null;
    final categories = (json['categories'] as List<dynamic>)
        .cast<Map<String, dynamic>>();
    return MediaSummary(
      key: (type: type, id: json['id'] as int),
      title: json['title'] as String,
      slug: json['slug'] as String,
      poster: json['poster'] as String,
      year: json['year'] as String,
      rating: json['rating'] as String,
      isAdult: json['isAdult'] as bool? ?? false,
      categories: [
        for (final category in categories)
          (
            id: category['id'] as int,
            tmdbGenreId: category['tmdbGenreId'] as int,
            name: category['name'] as String,
          ),
      ],
      resolution: json['resolution'] as String?,
      seasons: json['seasons'] as int?,
    );
  } on Object {
    return null;
  }
}

final class HiveWatchlistRepository implements WatchlistRepository {
  const HiveWatchlistRepository(this._box);

  final Box<String> _box;

  @override
  Future<List<MediaSummary>> load() async {
    final items = <MediaSummary>[];
    for (final key in _box.keys) {
      final raw = _box.get(key);
      if (raw == null) continue;
      final media = decodeWatchlistMedia(raw);
      if (media != null) items.add(media);
    }
    return List.unmodifiable(items);
  }

  @override
  Future<void> add(MediaSummary media) async {
    await _box.put(watchlistKey(media.key), encodeWatchlistMedia(media));
  }

  @override
  Future<void> remove(MediaKey key) async {
    await _box.delete(watchlistKey(key));
  }
}

final class InMemoryWatchlistRepository implements WatchlistRepository {
  final _items = <String, MediaSummary>{};

  @override
  Future<List<MediaSummary>> load() async => List.unmodifiable(_items.values);

  @override
  Future<void> add(MediaSummary media) async {
    _items[watchlistKey(media.key)] = media;
  }

  @override
  Future<void> remove(MediaKey key) async {
    _items.remove(watchlistKey(key));
  }
}
