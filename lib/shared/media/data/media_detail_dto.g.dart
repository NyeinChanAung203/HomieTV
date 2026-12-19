// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MediaDetailDto _$MediaDetailDtoFromJson(Map<String, dynamic> json) =>
    _MediaDetailDto(
      overview: json['overview'] as String?,
      tagline: json['tagline'] as String?,
      originalTitle: json['original_title'] as String?,
      releaseDate: json['release_date'] as String?,
      runtime: json['runtime'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      directors: (json['directors'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      casts: (json['casts'] as List<dynamic>?)
          ?.map((e) => CreditDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => TagDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      seasons: (json['seasons'] as List<dynamic>?)
          ?.map((e) => SeasonDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      movieDownloadLinks: (json['movie_download_links'] as List<dynamic>?)
          ?.map((e) => DownloadLinkDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      zipDownloadLinks: (json['zip_download_links'] as List<dynamic>?)
          ?.map((e) => DownloadLinkDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MediaDetailDtoToJson(_MediaDetailDto instance) =>
    <String, dynamic>{
      'overview': instance.overview,
      'tagline': instance.tagline,
      'original_title': instance.originalTitle,
      'release_date': instance.releaseDate,
      'runtime': instance.runtime,
      'backdrop_path': instance.backdropPath,
      'directors': instance.directors,
      'casts': instance.casts,
      'tags': instance.tags,
      'seasons': instance.seasons,
      'movie_download_links': instance.movieDownloadLinks,
      'zip_download_links': instance.zipDownloadLinks,
    };

_DownloadLinkDto _$DownloadLinkDtoFromJson(Map<String, dynamic> json) =>
    _DownloadLinkDto(
      serverName: json['server_name'] as String? ?? '',
      url: json['url'] as String? ?? '',
      size: json['size'] as String?,
      quality: json['quality'] as String?,
      resolution: json['resolution'] as String?,
      viewable: json['viewable'] as String?,
    );

Map<String, dynamic> _$DownloadLinkDtoToJson(_DownloadLinkDto instance) =>
    <String, dynamic>{
      'server_name': instance.serverName,
      'url': instance.url,
      'size': instance.size,
      'quality': instance.quality,
      'resolution': instance.resolution,
      'viewable': instance.viewable,
    };

_CreditDto _$CreditDtoFromJson(Map<String, dynamic> json) => _CreditDto(
  name: json['name'] as String,
  profilePath: json['profile_path'] as String?,
);

Map<String, dynamic> _$CreditDtoToJson(_CreditDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'profile_path': instance.profilePath,
    };

_TagDto _$TagDtoFromJson(Map<String, dynamic> json) =>
    _TagDto(name: json['name'] as String);

Map<String, dynamic> _$TagDtoToJson(_TagDto instance) => <String, dynamic>{
  'name': instance.name,
};

_SeasonDto _$SeasonDtoFromJson(Map<String, dynamic> json) => _SeasonDto(
  name: json['name'] as String,
  episodes:
      (json['episodes'] as List<dynamic>?)
          ?.map((e) => EpisodeDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$SeasonDtoToJson(_SeasonDto instance) =>
    <String, dynamic>{'name': instance.name, 'episodes': instance.episodes};

_EpisodeDto _$EpisodeDtoFromJson(Map<String, dynamic> json) => _EpisodeDto(
  episodeNumber: (json['episode_number'] as num).toInt(),
  name: json['name'] as String,
  poster: json['poster'] as String?,
  airDate: json['air_date'] as String?,
  runtime: json['runtime'] as String?,
  tvshowDownloadLinks: (json['tvshow_download_links'] as List<dynamic>?)
      ?.map((e) => DownloadLinkDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EpisodeDtoToJson(_EpisodeDto instance) =>
    <String, dynamic>{
      'episode_number': instance.episodeNumber,
      'name': instance.name,
      'poster': instance.poster,
      'air_date': instance.airDate,
      'runtime': instance.runtime,
      'tvshow_download_links': instance.tvshowDownloadLinks,
    };
