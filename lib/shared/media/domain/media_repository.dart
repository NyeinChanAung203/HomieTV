import 'media.dart';

abstract interface class MediaRepository {
  Future<MediaDetail> fetchDetails(MediaKey key, String slug);
  Future<CatalogPage> fetchCatalog(MediaType type, {int page = 1});
  Future<CatalogPage> fetchCatalogByGenre(
    MediaType type,
    int genreId, {
    int page = 1,
  });
  Future<SearchPage> searchMedia(String keyword, {int page = 1});
  Future<int> fetchTrendingMovieTagId();
  Future<CatalogPage> fetchTrendingMovies(int tagId, {int page = 1});
  Future<int> fetchTrendingSeriesTagId();
  Future<CatalogPage> fetchTrendingSeries(int tagId, {int page = 1});
  Future<List<NamedMediaFilter>> fetchTags(MediaType type);
  Future<List<NamedMediaFilter>> fetchGenres(MediaType type);
  Future<List<MediaYearFilter>> fetchYears(MediaType type);
}

final class TrendingTagNotFound implements Exception {
  const TrendingTagNotFound();

  @override
  String toString() => 'TrendingTagNotFound';
}
