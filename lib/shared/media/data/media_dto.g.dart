// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApiResponseDto<T> _$ApiResponseDtoFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _ApiResponseDto<T>(
  success: json['success'] as bool,
  message: json['message'] as String,
  data: (json['data'] as List<dynamic>).map(fromJsonT).toList(),
);

Map<String, dynamic> _$ApiResponseDtoToJson<T>(
  _ApiResponseDto<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data.map(toJsonT).toList(),
};

_CatalogPaginationDto _$CatalogPaginationDtoFromJson(
  Map<String, dynamic> json,
) => _CatalogPaginationDto(
  links: CatalogLinksDto.fromJson(json['links'] as Map<String, dynamic>),
  meta: CatalogMetaDto.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CatalogPaginationDtoToJson(
  _CatalogPaginationDto instance,
) => <String, dynamic>{'links': instance.links, 'meta': instance.meta};

_CatalogLinksDto _$CatalogLinksDtoFromJson(Map<String, dynamic> json) {
  $checkKeys(json, requiredKeys: const ['next', 'prev']);
  return _CatalogLinksDto(
    next: json['next'] as String?,
    prev: json['prev'] as String?,
  );
}

Map<String, dynamic> _$CatalogLinksDtoToJson(_CatalogLinksDto instance) =>
    <String, dynamic>{'next': instance.next, 'prev': instance.prev};

_CatalogMetaDto _$CatalogMetaDtoFromJson(Map<String, dynamic> json) =>
    _CatalogMetaDto(
      currentPage: (json['current_page'] as num).toInt(),
      lastPage: (json['last_page'] as num).toInt(),
      total: (json['total'] as num).toInt(),
    );

Map<String, dynamic> _$CatalogMetaDtoToJson(_CatalogMetaDto instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
      'total': instance.total,
    };

_TrendingPaginationDto _$TrendingPaginationDtoFromJson(
  Map<String, dynamic> json,
) => _TrendingPaginationDto(next: json['next'] as bool);

Map<String, dynamic> _$TrendingPaginationDtoToJson(
  _TrendingPaginationDto instance,
) => <String, dynamic>{'next': instance.next};

_MediaDto _$MediaDtoFromJson(Map<String, dynamic> json) => _MediaDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  slug: json['slug'] as String,
  year: json['year'] as String,
  poster: json['poster'] as String,
  rating: json['rating'] as String,
  resolution: json['resolution'] as String?,
  isAdult: (json['is_adult'] as num).toInt(),
  categories: (json['categories'] as List<dynamic>)
      .map((e) => CategoryDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  seasons: (json['seasons'] as num?)?.toInt(),
  type: json['type'] as String,
  homietv: (json['homietv'] as num).toInt(),
  ysflix: (json['ysflix'] as num).toInt(),
);

Map<String, dynamic> _$MediaDtoToJson(_MediaDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'slug': instance.slug,
  'year': instance.year,
  'poster': instance.poster,
  'rating': instance.rating,
  'resolution': instance.resolution,
  'is_adult': instance.isAdult,
  'categories': instance.categories,
  'seasons': instance.seasons,
  'type': instance.type,
  'homietv': instance.homietv,
  'ysflix': instance.ysflix,
};

_CategoryDto _$CategoryDtoFromJson(Map<String, dynamic> json) => _CategoryDto(
  id: (json['id'] as num).toInt(),
  tmdbGenreId: (json['tmdb_genre_id'] as num).toInt(),
  name: json['name'] as String,
);

Map<String, dynamic> _$CategoryDtoToJson(_CategoryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tmdb_genre_id': instance.tmdbGenreId,
      'name': instance.name,
    };

_NamedFilterDto _$NamedFilterDtoFromJson(Map<String, dynamic> json) =>
    _NamedFilterDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      moviesCount: (json['movies_count'] as num?)?.toInt(),
      tvShowsCount: (json['tv_shows_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$NamedFilterDtoToJson(_NamedFilterDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'movies_count': instance.moviesCount,
      'tv_shows_count': instance.tvShowsCount,
    };

_YearFilterDto _$YearFilterDtoFromJson(Map<String, dynamic> json) =>
    _YearFilterDto(
      year: json['year'] as String,
      moviesCount: (json['movies_count'] as num?)?.toInt(),
      tvShowsCount: (json['tv_shows_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$YearFilterDtoToJson(_YearFilterDto instance) =>
    <String, dynamic>{
      'year': instance.year,
      'movies_count': instance.moviesCount,
      'tv_shows_count': instance.tvShowsCount,
    };
