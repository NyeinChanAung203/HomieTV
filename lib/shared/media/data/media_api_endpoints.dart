import '../domain/media.dart';

/// Every HomieTV public API path used by the app. Paths are relative to
/// [baseUrl].
abstract final class MediaApiEndpoints {
  static const baseUrl = 'https://www.homietv.com/api/';

  static const search = 'search';

  static String mediaPath(MediaType type) =>
      type == MediaType.movie ? 'movies' : 'tv-shows';

  static String filterPrefix(MediaType type) =>
      type == MediaType.movie ? 'movie' : 'tv-show';

  static String detail(MediaType type, String slug) =>
      '${mediaPath(type)}/${Uri.encodeComponent(slug)}';

  static String catalog(MediaType type) =>
      type == MediaType.series ? 'tv-shows/all' : mediaPath(type);

  static String catalogByGenre(MediaType type, int genreId) =>
      '${filterPrefix(type)}-genres/$genreId';

  static String years(MediaType type) => '${filterPrefix(type)}-years';

  static String genres(MediaType type) => '${filterPrefix(type)}-genres';

  static String tags(MediaType type) => '${filterPrefix(type)}-tags';

  static String tagMovies(int tagId) => 'movie-tags/$tagId';

  static String tvShowTag(int tagId) => 'tv-show-tags/$tagId';
}

// Trending movies are resolved from the "Trending" entry in /api/movie-tags,
// then paged through /api/movie-tags/{id}?page={page}.
// Trending series are resolved from the "Trending" entry in /api/tv-show-tags,
// then paged through /api/tv-show-tags/{id}?page={page}.
// https://www.homietv.com/api/movie-tags
// https://www.homietv.com/api/movie-tags/7?page=1
//
// https://www.homietv.com/api/tv-show-tags
// https://www.homietv.com/api/tv-show-tags/7?page=1
