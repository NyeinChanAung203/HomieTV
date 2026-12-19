enum MediaType { movie, series }

typedef MediaKey = ({MediaType type, int id});

typedef MediaCategory = ({int id, int tmdbGenreId, String name});

final class MediaSummary {
  MediaSummary({
    required this.key,
    required this.title,
    required this.slug,
    required this.poster,
    required this.year,
    required this.rating,
    required this.isAdult,
    required Iterable<MediaCategory> categories,
    this.resolution,
    this.seasons,
  }) : categories = List.unmodifiable(categories);

  final MediaKey key;
  final String title;
  final String slug;
  final String poster;
  final String year;
  final String rating;
  final bool isAdult;
  final List<MediaCategory> categories;
  final String? resolution;
  final int? seasons;
}

final class CatalogPage {
  CatalogPage({
    required Iterable<MediaSummary> items,
    required this.nextLink,
    required this.previousLink,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  }) : items = List.unmodifiable(items);

  final List<MediaSummary> items;
  final String? nextLink;
  final String? previousLink;
  final int currentPage;
  final int lastPage;
  final int total;
}

final class SearchPage {
  SearchPage({
    required Iterable<MediaSummary> items,
    required this.currentPage,
    required this.nextPage,
    required this.total,
  }) : items = List.unmodifiable(items);

  final List<MediaSummary> items;
  final int currentPage;
  final int? nextPage;
  final int total;
}

typedef NamedMediaFilter = ({int id, String name, int count});

typedef MediaYearFilter = ({String year, int count});

typedef MediaCredit = ({String name, String? image});
typedef MediaDownloadLink = ({
  String serverName,
  String url,
  String? size,
  String? quality,
  String? resolution,
  String? viewable,
});
typedef MediaEpisode = ({
  int number,
  String name,
  String? poster,
  String? airDate,
  String? runtime,
  List<MediaDownloadLink> downloads,
});
typedef MediaSeason = ({String name, List<MediaEpisode> episodes});

final class MediaDetail {
  MediaDetail({
    required this.summary,
    this.overview,
    this.tagline,
    this.originalTitle,
    this.releaseDate,
    this.runtime,
    this.backdrop,
    Iterable<String> directors = const [],
    Iterable<MediaCredit> cast = const [],
    Iterable<String> tags = const [],
    Iterable<MediaSeason> seasons = const [],
    Iterable<MediaDownloadLink> downloads = const [],
  }) : directors = List.unmodifiable(directors),
       cast = List.unmodifiable(cast),
       tags = List.unmodifiable(tags),
       seasons = List.unmodifiable(seasons),
       downloads = List.unmodifiable(downloads);

  final MediaSummary summary;
  final String? overview,
      tagline,
      originalTitle,
      releaseDate,
      runtime,
      backdrop;
  final List<String> directors, tags;
  final List<MediaCredit> cast;
  final List<MediaSeason> seasons;
  final List<MediaDownloadLink> downloads;
}
