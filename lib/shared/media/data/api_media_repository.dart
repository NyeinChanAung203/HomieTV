import '../domain/media.dart';
import '../domain/media_repository.dart';
import 'media_api_client.dart';
import 'media_api_endpoints.dart';
import 'media_dto.dart';
import 'media_detail_dto.dart';

final class ApiMediaRepository implements MediaRepository {
  const ApiMediaRepository(this._client);

  final MediaApiClient _client;

  @override
  Future<MediaDetail> fetchDetails(MediaKey key, String slug) =>
      _client.get(MediaApiEndpoints.detail(key.type, slug), (json) {
        if (json['success'] != true) {
          throw const FormatException('Invalid detail envelope');
        }
        final data = json['data'] as Map<String, dynamic>;
        final summary = _toSummary(
          MediaDto.fromJson({
            ...data,
            if (key.type == MediaType.series)
              'seasons': (data['seasons'] as List?)?.length,
          }),
        );
        if (summary.key != key) {
          throw const FormatException('Mismatched detail identity');
        }
        final details = MediaDetailDto.fromJson({
          ...data,
          if (key.type == MediaType.movie) 'seasons': null,
        });
        return MediaDetail(
          summary: summary,
          overview: details.overview,
          tagline: details.tagline,
          originalTitle: details.originalTitle,
          releaseDate: details.releaseDate,
          runtime: details.runtime,
          backdrop: details.backdropPath,
          directors: details.directors ?? const [],
          cast:
              details.casts?.map(
                (item) => (name: item.name, image: item.profilePath),
              ) ??
              const [],
          tags: details.tags?.map((tag) => tag.name) ?? const [],
          downloads: _toDownloadLinks([
            ...?details.movieDownloadLinks,
            ...?details.zipDownloadLinks,
          ]),
          seasons:
              details.seasons?.map(
                (season) => (
                  name: season.name,
                  episodes: List<MediaEpisode>.unmodifiable(
                    (season.episodes.toList()..sort(
                          (a, b) => a.episodeNumber.compareTo(b.episodeNumber),
                        ))
                        .map(
                          (episode) => (
                            number: episode.episodeNumber,
                            name: episode.name,
                            poster: episode.poster,
                            airDate: episode.airDate,
                            runtime: episode.runtime,
                            downloads: _toDownloadLinks(
                              episode.tvshowDownloadLinks,
                            ),
                          ),
                        ),
                  ),
                ),
              ) ??
              const [],
        );
      });

  @override
  Future<CatalogPage> fetchCatalog(MediaType type, {int page = 1}) {
    if (page < 1) throw RangeError.range(page, 1, null, 'page');
    return _client.get(
      MediaApiEndpoints.catalog(type),
      _decodeCatalog,
      queryParameters: page == 1 ? null : {'page': page},
    );
  }

  @override
  Future<CatalogPage> fetchCatalogByGenre(
    MediaType type,
    int genreId, {
    int page = 1,
  }) {
    if (page < 1) throw RangeError.range(page, 1, null, 'page');
    if (genreId < 1) throw RangeError.range(genreId, 1, null, 'genreId');
    return _client.get(
      MediaApiEndpoints.catalogByGenre(type, genreId),
      _decodeCatalog,
      queryParameters: page == 1 ? null : {'page': page},
    );
  }

  @override
  Future<SearchPage> searchMedia(String keyword, {int page = 1}) {
    if (page < 1) throw RangeError.range(page, 1, null, 'page');
    return _client.get(
      MediaApiEndpoints.search,
      _decodeSearch,
      queryParameters: {'keyword': keyword, 'page': page},
    );
  }

  static SearchPage _decodeSearch(Map<String, dynamic> json) {
    final raw = json['data'];
    if (raw is! List) throw const FormatException('Invalid search envelope');
    final data = <Map<String, dynamic>>[];
    for (final entry in raw) {
      if (entry is! Map<String, dynamic>) {
        throw const FormatException('Invalid search item');
      }
      final type = entry['type'];
      if (type != 'movie' && type != 'tv-show') continue;
      data.add({
        ...entry,
        'categories': entry['categories'] ?? const <Object>[],
      });
    }
    final page = _decodeCatalog({...json, 'data': data});
    return SearchPage(
      items: page.items,
      currentPage: page.currentPage,
      nextPage: _searchNextPage(page),
      total: page.total,
    );
  }

  static int? _searchNextPage(CatalogPage page) {
    final link = Uri.tryParse(page.nextLink ?? '');
    final number = int.tryParse(link?.queryParameters['page'] ?? '');
    if (number == null || number <= page.currentPage) return null;
    return number;
  }

  static CatalogPage _decodeCatalog(Map<String, dynamic> json) {
    final items = _readItems(json, MediaDto.fromJson);
    final pagination = CatalogPaginationDto.fromJson(json);
    return CatalogPage(
      items: items.map(_toSummary),
      nextLink: pagination.links.next,
      previousLink: pagination.links.prev,
      currentPage: pagination.meta.currentPage,
      lastPage: pagination.meta.lastPage,
      total: pagination.meta.total,
    );
  }

  @override
  Future<int> fetchTrendingSeriesTagId() async {
    final tags = await fetchTags(MediaType.series);
    for (final tag in tags) {
      if (tag.name.trim() == 'Trending') return tag.id;
    }
    throw const TrendingTagNotFound();
  }

  @override
  Future<CatalogPage> fetchTrendingSeries(int tagId, {int page = 1}) {
    if (page < 1) throw RangeError.range(page, 1, null, 'page');
    if (tagId < 1) throw RangeError.range(tagId, 1, null, 'tagId');
    return _client.get(
      MediaApiEndpoints.tvShowTag(tagId),
      _decodeCatalog,
      queryParameters: page == 1 ? null : {'page': page},
    );
  }

  @override
  Future<int> fetchTrendingMovieTagId() async {
    final tags = await fetchTags(MediaType.movie);
    for (final tag in tags) {
      if (tag.name.trim() == 'Trending') return tag.id;
    }
    throw const TrendingTagNotFound();
  }

  @override
  Future<CatalogPage> fetchTrendingMovies(int tagId, {int page = 1}) {
    if (page < 1) throw RangeError.range(page, 1, null, 'page');
    if (tagId < 1) throw RangeError.range(tagId, 1, null, 'tagId');
    return _client.get(
      MediaApiEndpoints.tagMovies(tagId),
      _decodeCatalog,
      queryParameters: page == 1 ? null : {'page': page},
    );
  }

  @override
  Future<List<NamedMediaFilter>> fetchTags(MediaType type) =>
      _fetchNamedFilters(type, MediaApiEndpoints.tags(type));

  @override
  Future<List<NamedMediaFilter>> fetchGenres(MediaType type) =>
      _fetchNamedFilters(type, MediaApiEndpoints.genres(type));

  @override
  Future<List<MediaYearFilter>> fetchYears(MediaType type) =>
      _client.get(MediaApiEndpoints.years(type), (json) {
        final filters = _readItems(json, YearFilterDto.fromJson);
        return List.unmodifiable(
          filters.map(
            (filter) => (
              year: filter.year,
              count: _count(type, filter.moviesCount, filter.tvShowsCount),
            ),
          ),
        );
      });

  Future<List<NamedMediaFilter>> _fetchNamedFilters(
    MediaType type,
    String path,
  ) => _client.get(path, (json) {
    final filters = _readItems(json, NamedFilterDto.fromJson);
    return List.unmodifiable(
      filters.map(
        (filter) => (
          id: filter.id,
          name: filter.name,
          count: _count(type, filter.moviesCount, filter.tvShowsCount),
        ),
      ),
    );
  });

  static List<T> _readItems<T>(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) decode,
  ) => ApiResponseDto<T>.fromJson(
    json,
    (item) => decode(item as Map<String, dynamic>),
  ).data;

  static List<MediaDownloadLink> _toDownloadLinks(
    Iterable<DownloadLinkDto>? links,
  ) => List.unmodifiable(links?.map(_toDownloadLink).nonNulls ?? const []);

  static MediaDownloadLink? _toDownloadLink(DownloadLinkDto dto) {
    final uri = Uri.tryParse(dto.url);
    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.host.isEmpty) {
      return null;
    }
    return (
      serverName: dto.serverName,
      url: dto.url,
      size: dto.size,
      quality: dto.quality,
      resolution: dto.resolution,
      viewable: dto.viewable,
    );
  }

  static MediaSummary _toSummary(MediaDto dto) {
    final type = switch (dto.type) {
      'movie' => MediaType.movie,
      'tv-show' => MediaType.series,
      _ => throw const FormatException('Unknown media type'),
    };
    return MediaSummary(
      key: (type: type, id: dto.id),
      title: dto.title,
      slug: dto.slug,
      poster: dto.poster,
      year: dto.year,
      rating: dto.rating,
      isAdult: dto.isAdult != 0,
      resolution: dto.resolution,
      seasons: dto.seasons,
      categories: dto.categories.map(
        (category) => (
          id: category.id,
          tmdbGenreId: category.tmdbGenreId,
          name: category.name,
        ),
      ),
    );
  }

  static int _count(MediaType type, int? moviesCount, int? tvShowsCount) {
    final count = type == MediaType.movie ? moviesCount : tvShowsCount;
    if (count == null) throw const FormatException('Missing media count');
    return count;
  }
}
