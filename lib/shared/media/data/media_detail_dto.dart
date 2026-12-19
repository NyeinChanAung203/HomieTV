// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_detail_dto.freezed.dart';
part 'media_detail_dto.g.dart';

@freezed
abstract class MediaDetailDto with _$MediaDetailDto {
  const factory MediaDetailDto({
    String? overview,
    String? tagline,
    @JsonKey(name: 'original_title') String? originalTitle,
    @JsonKey(name: 'release_date') String? releaseDate,
    String? runtime,
    @JsonKey(name: 'backdrop_path') String? backdropPath,
    List<String>? directors,
    List<CreditDto>? casts,
    List<TagDto>? tags,
    List<SeasonDto>? seasons,
    @JsonKey(name: 'movie_download_links')
    List<DownloadLinkDto>? movieDownloadLinks,
    @JsonKey(name: 'zip_download_links')
    List<DownloadLinkDto>? zipDownloadLinks,
  }) = _MediaDetailDto;

  factory MediaDetailDto.fromJson(Map<String, dynamic> json) =>
      _$MediaDetailDtoFromJson(json);
}

@freezed
abstract class DownloadLinkDto with _$DownloadLinkDto {
  const factory DownloadLinkDto({
    @JsonKey(name: 'server_name') @Default('') String serverName,
    @Default('') String url,
    String? size,
    String? quality,
    String? resolution,
    String? viewable,
  }) = _DownloadLinkDto;
  factory DownloadLinkDto.fromJson(Map<String, dynamic> json) =>
      _$DownloadLinkDtoFromJson(json);
}

@freezed
abstract class CreditDto with _$CreditDto {
  const factory CreditDto({
    required String name,
    @JsonKey(name: 'profile_path') String? profilePath,
  }) = _CreditDto;
  factory CreditDto.fromJson(Map<String, dynamic> json) =>
      _$CreditDtoFromJson(json);
}

@freezed
abstract class TagDto with _$TagDto {
  const factory TagDto({required String name}) = _TagDto;
  factory TagDto.fromJson(Map<String, dynamic> json) => _$TagDtoFromJson(json);
}

@freezed
abstract class SeasonDto with _$SeasonDto {
  const factory SeasonDto({
    required String name,
    @Default([]) List<EpisodeDto> episodes,
  }) = _SeasonDto;
  factory SeasonDto.fromJson(Map<String, dynamic> json) =>
      _$SeasonDtoFromJson(json);
}

@freezed
abstract class EpisodeDto with _$EpisodeDto {
  const factory EpisodeDto({
    @JsonKey(name: 'episode_number') required int episodeNumber,
    required String name,
    String? poster,
    @JsonKey(name: 'air_date') String? airDate,
    String? runtime,
    @JsonKey(name: 'tvshow_download_links')
    List<DownloadLinkDto>? tvshowDownloadLinks,
  }) = _EpisodeDto;
  factory EpisodeDto.fromJson(Map<String, dynamic> json) =>
      _$EpisodeDtoFromJson(json);
}
