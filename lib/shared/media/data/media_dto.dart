// Freezed copies constructor parameter annotations to generated getters.
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_dto.freezed.dart';
part 'media_dto.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class ApiResponseDto<T> with _$ApiResponseDto<T> {
  const factory ApiResponseDto({
    required bool success,
    required String message,
    required List<T> data,
  }) = _ApiResponseDto<T>;

  factory ApiResponseDto.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$ApiResponseDtoFromJson(json, fromJsonT);
}

@freezed
abstract class CatalogPaginationDto with _$CatalogPaginationDto {
  const factory CatalogPaginationDto({
    required CatalogLinksDto links,
    required CatalogMetaDto meta,
  }) = _CatalogPaginationDto;

  factory CatalogPaginationDto.fromJson(Map<String, dynamic> json) =>
      _$CatalogPaginationDtoFromJson(json);
}

@freezed
abstract class CatalogLinksDto with _$CatalogLinksDto {
  const factory CatalogLinksDto({
    @JsonKey(required: true) required String? next,
    @JsonKey(required: true) required String? prev,
  }) = _CatalogLinksDto;

  factory CatalogLinksDto.fromJson(Map<String, dynamic> json) =>
      _$CatalogLinksDtoFromJson(json);
}

@freezed
abstract class CatalogMetaDto with _$CatalogMetaDto {
  const factory CatalogMetaDto({
    @JsonKey(name: 'current_page') required int currentPage,
    @JsonKey(name: 'last_page') required int lastPage,
    required int total,
  }) = _CatalogMetaDto;

  factory CatalogMetaDto.fromJson(Map<String, dynamic> json) =>
      _$CatalogMetaDtoFromJson(json);
}

@freezed
abstract class TrendingPaginationDto with _$TrendingPaginationDto {
  const factory TrendingPaginationDto({required bool next}) =
      _TrendingPaginationDto;

  factory TrendingPaginationDto.fromJson(Map<String, dynamic> json) =>
      _$TrendingPaginationDtoFromJson(json);
}

@freezed
abstract class MediaDto with _$MediaDto {
  const factory MediaDto({
    required int id,
    required String title,
    required String slug,
    required String year,
    required String poster,
    required String rating,
    String? resolution,
    @JsonKey(name: 'is_adult') required int isAdult,
    required List<CategoryDto> categories,
    int? seasons,
    required String type,
    required int homietv,
    required int ysflix,
  }) = _MediaDto;

  factory MediaDto.fromJson(Map<String, dynamic> json) =>
      _$MediaDtoFromJson(json);
}

@freezed
abstract class CategoryDto with _$CategoryDto {
  const factory CategoryDto({
    required int id,
    @JsonKey(name: 'tmdb_genre_id') required int tmdbGenreId,
    required String name,
  }) = _CategoryDto;

  factory CategoryDto.fromJson(Map<String, dynamic> json) =>
      _$CategoryDtoFromJson(json);
}

@freezed
abstract class NamedFilterDto with _$NamedFilterDto {
  const factory NamedFilterDto({
    required int id,
    required String name,
    @JsonKey(name: 'movies_count') int? moviesCount,
    @JsonKey(name: 'tv_shows_count') int? tvShowsCount,
  }) = _NamedFilterDto;

  factory NamedFilterDto.fromJson(Map<String, dynamic> json) =>
      _$NamedFilterDtoFromJson(json);
}

@freezed
abstract class YearFilterDto with _$YearFilterDto {
  const factory YearFilterDto({
    required String year,
    @JsonKey(name: 'movies_count') int? moviesCount,
    @JsonKey(name: 'tv_shows_count') int? tvShowsCount,
  }) = _YearFilterDto;

  factory YearFilterDto.fromJson(Map<String, dynamic> json) =>
      _$YearFilterDtoFromJson(json);
}
