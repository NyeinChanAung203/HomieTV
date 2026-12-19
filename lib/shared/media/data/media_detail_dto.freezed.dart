// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_detail_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MediaDetailDto {

 String? get overview; String? get tagline;@JsonKey(name: 'original_title') String? get originalTitle;@JsonKey(name: 'release_date') String? get releaseDate; String? get runtime;@JsonKey(name: 'backdrop_path') String? get backdropPath; List<String>? get directors; List<CreditDto>? get casts; List<TagDto>? get tags; List<SeasonDto>? get seasons;@JsonKey(name: 'movie_download_links') List<DownloadLinkDto>? get movieDownloadLinks;@JsonKey(name: 'zip_download_links') List<DownloadLinkDto>? get zipDownloadLinks;
/// Create a copy of MediaDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaDetailDtoCopyWith<MediaDetailDto> get copyWith => _$MediaDetailDtoCopyWithImpl<MediaDetailDto>(this as MediaDetailDto, _$identity);

  /// Serializes this MediaDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaDetailDto&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.tagline, tagline) || other.tagline == tagline)&&(identical(other.originalTitle, originalTitle) || other.originalTitle == originalTitle)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.runtime, runtime) || other.runtime == runtime)&&(identical(other.backdropPath, backdropPath) || other.backdropPath == backdropPath)&&const DeepCollectionEquality().equals(other.directors, directors)&&const DeepCollectionEquality().equals(other.casts, casts)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.seasons, seasons)&&const DeepCollectionEquality().equals(other.movieDownloadLinks, movieDownloadLinks)&&const DeepCollectionEquality().equals(other.zipDownloadLinks, zipDownloadLinks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,overview,tagline,originalTitle,releaseDate,runtime,backdropPath,const DeepCollectionEquality().hash(directors),const DeepCollectionEquality().hash(casts),const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(seasons),const DeepCollectionEquality().hash(movieDownloadLinks),const DeepCollectionEquality().hash(zipDownloadLinks));

@override
String toString() {
  return 'MediaDetailDto(overview: $overview, tagline: $tagline, originalTitle: $originalTitle, releaseDate: $releaseDate, runtime: $runtime, backdropPath: $backdropPath, directors: $directors, casts: $casts, tags: $tags, seasons: $seasons, movieDownloadLinks: $movieDownloadLinks, zipDownloadLinks: $zipDownloadLinks)';
}


}

/// @nodoc
abstract mixin class $MediaDetailDtoCopyWith<$Res>  {
  factory $MediaDetailDtoCopyWith(MediaDetailDto value, $Res Function(MediaDetailDto) _then) = _$MediaDetailDtoCopyWithImpl;
@useResult
$Res call({
 String? overview, String? tagline,@JsonKey(name: 'original_title') String? originalTitle,@JsonKey(name: 'release_date') String? releaseDate, String? runtime,@JsonKey(name: 'backdrop_path') String? backdropPath, List<String>? directors, List<CreditDto>? casts, List<TagDto>? tags, List<SeasonDto>? seasons,@JsonKey(name: 'movie_download_links') List<DownloadLinkDto>? movieDownloadLinks,@JsonKey(name: 'zip_download_links') List<DownloadLinkDto>? zipDownloadLinks
});




}
/// @nodoc
class _$MediaDetailDtoCopyWithImpl<$Res>
    implements $MediaDetailDtoCopyWith<$Res> {
  _$MediaDetailDtoCopyWithImpl(this._self, this._then);

  final MediaDetailDto _self;
  final $Res Function(MediaDetailDto) _then;

/// Create a copy of MediaDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? overview = freezed,Object? tagline = freezed,Object? originalTitle = freezed,Object? releaseDate = freezed,Object? runtime = freezed,Object? backdropPath = freezed,Object? directors = freezed,Object? casts = freezed,Object? tags = freezed,Object? seasons = freezed,Object? movieDownloadLinks = freezed,Object? zipDownloadLinks = freezed,}) {
  return _then(_self.copyWith(
overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String?,tagline: freezed == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String?,originalTitle: freezed == originalTitle ? _self.originalTitle : originalTitle // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,runtime: freezed == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as String?,backdropPath: freezed == backdropPath ? _self.backdropPath : backdropPath // ignore: cast_nullable_to_non_nullable
as String?,directors: freezed == directors ? _self.directors : directors // ignore: cast_nullable_to_non_nullable
as List<String>?,casts: freezed == casts ? _self.casts : casts // ignore: cast_nullable_to_non_nullable
as List<CreditDto>?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagDto>?,seasons: freezed == seasons ? _self.seasons : seasons // ignore: cast_nullable_to_non_nullable
as List<SeasonDto>?,movieDownloadLinks: freezed == movieDownloadLinks ? _self.movieDownloadLinks : movieDownloadLinks // ignore: cast_nullable_to_non_nullable
as List<DownloadLinkDto>?,zipDownloadLinks: freezed == zipDownloadLinks ? _self.zipDownloadLinks : zipDownloadLinks // ignore: cast_nullable_to_non_nullable
as List<DownloadLinkDto>?,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaDetailDto].
extension MediaDetailDtoPatterns on MediaDetailDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaDetailDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _MediaDetailDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _MediaDetailDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? overview,  String? tagline, @JsonKey(name: 'original_title')  String? originalTitle, @JsonKey(name: 'release_date')  String? releaseDate,  String? runtime, @JsonKey(name: 'backdrop_path')  String? backdropPath,  List<String>? directors,  List<CreditDto>? casts,  List<TagDto>? tags,  List<SeasonDto>? seasons, @JsonKey(name: 'movie_download_links')  List<DownloadLinkDto>? movieDownloadLinks, @JsonKey(name: 'zip_download_links')  List<DownloadLinkDto>? zipDownloadLinks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaDetailDto() when $default != null:
return $default(_that.overview,_that.tagline,_that.originalTitle,_that.releaseDate,_that.runtime,_that.backdropPath,_that.directors,_that.casts,_that.tags,_that.seasons,_that.movieDownloadLinks,_that.zipDownloadLinks);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? overview,  String? tagline, @JsonKey(name: 'original_title')  String? originalTitle, @JsonKey(name: 'release_date')  String? releaseDate,  String? runtime, @JsonKey(name: 'backdrop_path')  String? backdropPath,  List<String>? directors,  List<CreditDto>? casts,  List<TagDto>? tags,  List<SeasonDto>? seasons, @JsonKey(name: 'movie_download_links')  List<DownloadLinkDto>? movieDownloadLinks, @JsonKey(name: 'zip_download_links')  List<DownloadLinkDto>? zipDownloadLinks)  $default,) {final _that = this;
switch (_that) {
case _MediaDetailDto():
return $default(_that.overview,_that.tagline,_that.originalTitle,_that.releaseDate,_that.runtime,_that.backdropPath,_that.directors,_that.casts,_that.tags,_that.seasons,_that.movieDownloadLinks,_that.zipDownloadLinks);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? overview,  String? tagline, @JsonKey(name: 'original_title')  String? originalTitle, @JsonKey(name: 'release_date')  String? releaseDate,  String? runtime, @JsonKey(name: 'backdrop_path')  String? backdropPath,  List<String>? directors,  List<CreditDto>? casts,  List<TagDto>? tags,  List<SeasonDto>? seasons, @JsonKey(name: 'movie_download_links')  List<DownloadLinkDto>? movieDownloadLinks, @JsonKey(name: 'zip_download_links')  List<DownloadLinkDto>? zipDownloadLinks)?  $default,) {final _that = this;
switch (_that) {
case _MediaDetailDto() when $default != null:
return $default(_that.overview,_that.tagline,_that.originalTitle,_that.releaseDate,_that.runtime,_that.backdropPath,_that.directors,_that.casts,_that.tags,_that.seasons,_that.movieDownloadLinks,_that.zipDownloadLinks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaDetailDto implements MediaDetailDto {
  const _MediaDetailDto({this.overview, this.tagline, @JsonKey(name: 'original_title') this.originalTitle, @JsonKey(name: 'release_date') this.releaseDate, this.runtime, @JsonKey(name: 'backdrop_path') this.backdropPath, final  List<String>? directors, final  List<CreditDto>? casts, final  List<TagDto>? tags, final  List<SeasonDto>? seasons, @JsonKey(name: 'movie_download_links') final  List<DownloadLinkDto>? movieDownloadLinks, @JsonKey(name: 'zip_download_links') final  List<DownloadLinkDto>? zipDownloadLinks}): _directors = directors,_casts = casts,_tags = tags,_seasons = seasons,_movieDownloadLinks = movieDownloadLinks,_zipDownloadLinks = zipDownloadLinks;
  factory _MediaDetailDto.fromJson(Map<String, dynamic> json) => _$MediaDetailDtoFromJson(json);

@override final  String? overview;
@override final  String? tagline;
@override@JsonKey(name: 'original_title') final  String? originalTitle;
@override@JsonKey(name: 'release_date') final  String? releaseDate;
@override final  String? runtime;
@override@JsonKey(name: 'backdrop_path') final  String? backdropPath;
 final  List<String>? _directors;
@override List<String>? get directors {
  final value = _directors;
  if (value == null) return null;
  if (_directors is EqualUnmodifiableListView) return _directors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<CreditDto>? _casts;
@override List<CreditDto>? get casts {
  final value = _casts;
  if (value == null) return null;
  if (_casts is EqualUnmodifiableListView) return _casts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<TagDto>? _tags;
@override List<TagDto>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<SeasonDto>? _seasons;
@override List<SeasonDto>? get seasons {
  final value = _seasons;
  if (value == null) return null;
  if (_seasons is EqualUnmodifiableListView) return _seasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<DownloadLinkDto>? _movieDownloadLinks;
@override@JsonKey(name: 'movie_download_links') List<DownloadLinkDto>? get movieDownloadLinks {
  final value = _movieDownloadLinks;
  if (value == null) return null;
  if (_movieDownloadLinks is EqualUnmodifiableListView) return _movieDownloadLinks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<DownloadLinkDto>? _zipDownloadLinks;
@override@JsonKey(name: 'zip_download_links') List<DownloadLinkDto>? get zipDownloadLinks {
  final value = _zipDownloadLinks;
  if (value == null) return null;
  if (_zipDownloadLinks is EqualUnmodifiableListView) return _zipDownloadLinks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of MediaDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaDetailDtoCopyWith<_MediaDetailDto> get copyWith => __$MediaDetailDtoCopyWithImpl<_MediaDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaDetailDto&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.tagline, tagline) || other.tagline == tagline)&&(identical(other.originalTitle, originalTitle) || other.originalTitle == originalTitle)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.runtime, runtime) || other.runtime == runtime)&&(identical(other.backdropPath, backdropPath) || other.backdropPath == backdropPath)&&const DeepCollectionEquality().equals(other._directors, _directors)&&const DeepCollectionEquality().equals(other._casts, _casts)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._seasons, _seasons)&&const DeepCollectionEquality().equals(other._movieDownloadLinks, _movieDownloadLinks)&&const DeepCollectionEquality().equals(other._zipDownloadLinks, _zipDownloadLinks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,overview,tagline,originalTitle,releaseDate,runtime,backdropPath,const DeepCollectionEquality().hash(_directors),const DeepCollectionEquality().hash(_casts),const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_seasons),const DeepCollectionEquality().hash(_movieDownloadLinks),const DeepCollectionEquality().hash(_zipDownloadLinks));

@override
String toString() {
  return 'MediaDetailDto(overview: $overview, tagline: $tagline, originalTitle: $originalTitle, releaseDate: $releaseDate, runtime: $runtime, backdropPath: $backdropPath, directors: $directors, casts: $casts, tags: $tags, seasons: $seasons, movieDownloadLinks: $movieDownloadLinks, zipDownloadLinks: $zipDownloadLinks)';
}


}

/// @nodoc
abstract mixin class _$MediaDetailDtoCopyWith<$Res> implements $MediaDetailDtoCopyWith<$Res> {
  factory _$MediaDetailDtoCopyWith(_MediaDetailDto value, $Res Function(_MediaDetailDto) _then) = __$MediaDetailDtoCopyWithImpl;
@override @useResult
$Res call({
 String? overview, String? tagline,@JsonKey(name: 'original_title') String? originalTitle,@JsonKey(name: 'release_date') String? releaseDate, String? runtime,@JsonKey(name: 'backdrop_path') String? backdropPath, List<String>? directors, List<CreditDto>? casts, List<TagDto>? tags, List<SeasonDto>? seasons,@JsonKey(name: 'movie_download_links') List<DownloadLinkDto>? movieDownloadLinks,@JsonKey(name: 'zip_download_links') List<DownloadLinkDto>? zipDownloadLinks
});




}
/// @nodoc
class __$MediaDetailDtoCopyWithImpl<$Res>
    implements _$MediaDetailDtoCopyWith<$Res> {
  __$MediaDetailDtoCopyWithImpl(this._self, this._then);

  final _MediaDetailDto _self;
  final $Res Function(_MediaDetailDto) _then;

/// Create a copy of MediaDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? overview = freezed,Object? tagline = freezed,Object? originalTitle = freezed,Object? releaseDate = freezed,Object? runtime = freezed,Object? backdropPath = freezed,Object? directors = freezed,Object? casts = freezed,Object? tags = freezed,Object? seasons = freezed,Object? movieDownloadLinks = freezed,Object? zipDownloadLinks = freezed,}) {
  return _then(_MediaDetailDto(
overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String?,tagline: freezed == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String?,originalTitle: freezed == originalTitle ? _self.originalTitle : originalTitle // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,runtime: freezed == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as String?,backdropPath: freezed == backdropPath ? _self.backdropPath : backdropPath // ignore: cast_nullable_to_non_nullable
as String?,directors: freezed == directors ? _self._directors : directors // ignore: cast_nullable_to_non_nullable
as List<String>?,casts: freezed == casts ? _self._casts : casts // ignore: cast_nullable_to_non_nullable
as List<CreditDto>?,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagDto>?,seasons: freezed == seasons ? _self._seasons : seasons // ignore: cast_nullable_to_non_nullable
as List<SeasonDto>?,movieDownloadLinks: freezed == movieDownloadLinks ? _self._movieDownloadLinks : movieDownloadLinks // ignore: cast_nullable_to_non_nullable
as List<DownloadLinkDto>?,zipDownloadLinks: freezed == zipDownloadLinks ? _self._zipDownloadLinks : zipDownloadLinks // ignore: cast_nullable_to_non_nullable
as List<DownloadLinkDto>?,
  ));
}


}


/// @nodoc
mixin _$DownloadLinkDto {

@JsonKey(name: 'server_name') String get serverName; String get url; String? get size; String? get quality; String? get resolution; String? get viewable;
/// Create a copy of DownloadLinkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadLinkDtoCopyWith<DownloadLinkDto> get copyWith => _$DownloadLinkDtoCopyWithImpl<DownloadLinkDto>(this as DownloadLinkDto, _$identity);

  /// Serializes this DownloadLinkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadLinkDto&&(identical(other.serverName, serverName) || other.serverName == serverName)&&(identical(other.url, url) || other.url == url)&&(identical(other.size, size) || other.size == size)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.resolution, resolution) || other.resolution == resolution)&&(identical(other.viewable, viewable) || other.viewable == viewable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serverName,url,size,quality,resolution,viewable);

@override
String toString() {
  return 'DownloadLinkDto(serverName: $serverName, url: $url, size: $size, quality: $quality, resolution: $resolution, viewable: $viewable)';
}


}

/// @nodoc
abstract mixin class $DownloadLinkDtoCopyWith<$Res>  {
  factory $DownloadLinkDtoCopyWith(DownloadLinkDto value, $Res Function(DownloadLinkDto) _then) = _$DownloadLinkDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'server_name') String serverName, String url, String? size, String? quality, String? resolution, String? viewable
});




}
/// @nodoc
class _$DownloadLinkDtoCopyWithImpl<$Res>
    implements $DownloadLinkDtoCopyWith<$Res> {
  _$DownloadLinkDtoCopyWithImpl(this._self, this._then);

  final DownloadLinkDto _self;
  final $Res Function(DownloadLinkDto) _then;

/// Create a copy of DownloadLinkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverName = null,Object? url = null,Object? size = freezed,Object? quality = freezed,Object? resolution = freezed,Object? viewable = freezed,}) {
  return _then(_self.copyWith(
serverName: null == serverName ? _self.serverName : serverName // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,quality: freezed == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String?,resolution: freezed == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String?,viewable: freezed == viewable ? _self.viewable : viewable // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DownloadLinkDto].
extension DownloadLinkDtoPatterns on DownloadLinkDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadLinkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadLinkDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadLinkDto value)  $default,){
final _that = this;
switch (_that) {
case _DownloadLinkDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadLinkDto value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadLinkDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_name')  String serverName,  String url,  String? size,  String? quality,  String? resolution,  String? viewable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadLinkDto() when $default != null:
return $default(_that.serverName,_that.url,_that.size,_that.quality,_that.resolution,_that.viewable);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_name')  String serverName,  String url,  String? size,  String? quality,  String? resolution,  String? viewable)  $default,) {final _that = this;
switch (_that) {
case _DownloadLinkDto():
return $default(_that.serverName,_that.url,_that.size,_that.quality,_that.resolution,_that.viewable);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'server_name')  String serverName,  String url,  String? size,  String? quality,  String? resolution,  String? viewable)?  $default,) {final _that = this;
switch (_that) {
case _DownloadLinkDto() when $default != null:
return $default(_that.serverName,_that.url,_that.size,_that.quality,_that.resolution,_that.viewable);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DownloadLinkDto implements DownloadLinkDto {
  const _DownloadLinkDto({@JsonKey(name: 'server_name') this.serverName = '', this.url = '', this.size, this.quality, this.resolution, this.viewable});
  factory _DownloadLinkDto.fromJson(Map<String, dynamic> json) => _$DownloadLinkDtoFromJson(json);

@override@JsonKey(name: 'server_name') final  String serverName;
@override@JsonKey() final  String url;
@override final  String? size;
@override final  String? quality;
@override final  String? resolution;
@override final  String? viewable;

/// Create a copy of DownloadLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadLinkDtoCopyWith<_DownloadLinkDto> get copyWith => __$DownloadLinkDtoCopyWithImpl<_DownloadLinkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DownloadLinkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadLinkDto&&(identical(other.serverName, serverName) || other.serverName == serverName)&&(identical(other.url, url) || other.url == url)&&(identical(other.size, size) || other.size == size)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.resolution, resolution) || other.resolution == resolution)&&(identical(other.viewable, viewable) || other.viewable == viewable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serverName,url,size,quality,resolution,viewable);

@override
String toString() {
  return 'DownloadLinkDto(serverName: $serverName, url: $url, size: $size, quality: $quality, resolution: $resolution, viewable: $viewable)';
}


}

/// @nodoc
abstract mixin class _$DownloadLinkDtoCopyWith<$Res> implements $DownloadLinkDtoCopyWith<$Res> {
  factory _$DownloadLinkDtoCopyWith(_DownloadLinkDto value, $Res Function(_DownloadLinkDto) _then) = __$DownloadLinkDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'server_name') String serverName, String url, String? size, String? quality, String? resolution, String? viewable
});




}
/// @nodoc
class __$DownloadLinkDtoCopyWithImpl<$Res>
    implements _$DownloadLinkDtoCopyWith<$Res> {
  __$DownloadLinkDtoCopyWithImpl(this._self, this._then);

  final _DownloadLinkDto _self;
  final $Res Function(_DownloadLinkDto) _then;

/// Create a copy of DownloadLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverName = null,Object? url = null,Object? size = freezed,Object? quality = freezed,Object? resolution = freezed,Object? viewable = freezed,}) {
  return _then(_DownloadLinkDto(
serverName: null == serverName ? _self.serverName : serverName // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,quality: freezed == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String?,resolution: freezed == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String?,viewable: freezed == viewable ? _self.viewable : viewable // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CreditDto {

 String get name;@JsonKey(name: 'profile_path') String? get profilePath;
/// Create a copy of CreditDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditDtoCopyWith<CreditDto> get copyWith => _$CreditDtoCopyWithImpl<CreditDto>(this as CreditDto, _$identity);

  /// Serializes this CreditDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditDto&&(identical(other.name, name) || other.name == name)&&(identical(other.profilePath, profilePath) || other.profilePath == profilePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,profilePath);

@override
String toString() {
  return 'CreditDto(name: $name, profilePath: $profilePath)';
}


}

/// @nodoc
abstract mixin class $CreditDtoCopyWith<$Res>  {
  factory $CreditDtoCopyWith(CreditDto value, $Res Function(CreditDto) _then) = _$CreditDtoCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'profile_path') String? profilePath
});




}
/// @nodoc
class _$CreditDtoCopyWithImpl<$Res>
    implements $CreditDtoCopyWith<$Res> {
  _$CreditDtoCopyWithImpl(this._self, this._then);

  final CreditDto _self;
  final $Res Function(CreditDto) _then;

/// Create a copy of CreditDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? profilePath = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profilePath: freezed == profilePath ? _self.profilePath : profilePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditDto].
extension CreditDtoPatterns on CreditDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditDto value)  $default,){
final _that = this;
switch (_that) {
case _CreditDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreditDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'profile_path')  String? profilePath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditDto() when $default != null:
return $default(_that.name,_that.profilePath);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'profile_path')  String? profilePath)  $default,) {final _that = this;
switch (_that) {
case _CreditDto():
return $default(_that.name,_that.profilePath);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'profile_path')  String? profilePath)?  $default,) {final _that = this;
switch (_that) {
case _CreditDto() when $default != null:
return $default(_that.name,_that.profilePath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditDto implements CreditDto {
  const _CreditDto({required this.name, @JsonKey(name: 'profile_path') this.profilePath});
  factory _CreditDto.fromJson(Map<String, dynamic> json) => _$CreditDtoFromJson(json);

@override final  String name;
@override@JsonKey(name: 'profile_path') final  String? profilePath;

/// Create a copy of CreditDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditDtoCopyWith<_CreditDto> get copyWith => __$CreditDtoCopyWithImpl<_CreditDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditDto&&(identical(other.name, name) || other.name == name)&&(identical(other.profilePath, profilePath) || other.profilePath == profilePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,profilePath);

@override
String toString() {
  return 'CreditDto(name: $name, profilePath: $profilePath)';
}


}

/// @nodoc
abstract mixin class _$CreditDtoCopyWith<$Res> implements $CreditDtoCopyWith<$Res> {
  factory _$CreditDtoCopyWith(_CreditDto value, $Res Function(_CreditDto) _then) = __$CreditDtoCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'profile_path') String? profilePath
});




}
/// @nodoc
class __$CreditDtoCopyWithImpl<$Res>
    implements _$CreditDtoCopyWith<$Res> {
  __$CreditDtoCopyWithImpl(this._self, this._then);

  final _CreditDto _self;
  final $Res Function(_CreditDto) _then;

/// Create a copy of CreditDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? profilePath = freezed,}) {
  return _then(_CreditDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profilePath: freezed == profilePath ? _self.profilePath : profilePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TagDto {

 String get name;
/// Create a copy of TagDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagDtoCopyWith<TagDto> get copyWith => _$TagDtoCopyWithImpl<TagDto>(this as TagDto, _$identity);

  /// Serializes this TagDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'TagDto(name: $name)';
}


}

/// @nodoc
abstract mixin class $TagDtoCopyWith<$Res>  {
  factory $TagDtoCopyWith(TagDto value, $Res Function(TagDto) _then) = _$TagDtoCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$TagDtoCopyWithImpl<$Res>
    implements $TagDtoCopyWith<$Res> {
  _$TagDtoCopyWithImpl(this._self, this._then);

  final TagDto _self;
  final $Res Function(TagDto) _then;

/// Create a copy of TagDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TagDto].
extension TagDtoPatterns on TagDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagDto value)  $default,){
final _that = this;
switch (_that) {
case _TagDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagDto value)?  $default,){
final _that = this;
switch (_that) {
case _TagDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagDto() when $default != null:
return $default(_that.name);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _TagDto():
return $default(_that.name);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _TagDto() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagDto implements TagDto {
  const _TagDto({required this.name});
  factory _TagDto.fromJson(Map<String, dynamic> json) => _$TagDtoFromJson(json);

@override final  String name;

/// Create a copy of TagDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagDtoCopyWith<_TagDto> get copyWith => __$TagDtoCopyWithImpl<_TagDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'TagDto(name: $name)';
}


}

/// @nodoc
abstract mixin class _$TagDtoCopyWith<$Res> implements $TagDtoCopyWith<$Res> {
  factory _$TagDtoCopyWith(_TagDto value, $Res Function(_TagDto) _then) = __$TagDtoCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$TagDtoCopyWithImpl<$Res>
    implements _$TagDtoCopyWith<$Res> {
  __$TagDtoCopyWithImpl(this._self, this._then);

  final _TagDto _self;
  final $Res Function(_TagDto) _then;

/// Create a copy of TagDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_TagDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SeasonDto {

 String get name; List<EpisodeDto> get episodes;
/// Create a copy of SeasonDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeasonDtoCopyWith<SeasonDto> get copyWith => _$SeasonDtoCopyWithImpl<SeasonDto>(this as SeasonDto, _$identity);

  /// Serializes this SeasonDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeasonDto&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.episodes, episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(episodes));

@override
String toString() {
  return 'SeasonDto(name: $name, episodes: $episodes)';
}


}

/// @nodoc
abstract mixin class $SeasonDtoCopyWith<$Res>  {
  factory $SeasonDtoCopyWith(SeasonDto value, $Res Function(SeasonDto) _then) = _$SeasonDtoCopyWithImpl;
@useResult
$Res call({
 String name, List<EpisodeDto> episodes
});




}
/// @nodoc
class _$SeasonDtoCopyWithImpl<$Res>
    implements $SeasonDtoCopyWith<$Res> {
  _$SeasonDtoCopyWithImpl(this._self, this._then);

  final SeasonDto _self;
  final $Res Function(SeasonDto) _then;

/// Create a copy of SeasonDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? episodes = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,episodes: null == episodes ? _self.episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<EpisodeDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [SeasonDto].
extension SeasonDtoPatterns on SeasonDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeasonDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeasonDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeasonDto value)  $default,){
final _that = this;
switch (_that) {
case _SeasonDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeasonDto value)?  $default,){
final _that = this;
switch (_that) {
case _SeasonDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  List<EpisodeDto> episodes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeasonDto() when $default != null:
return $default(_that.name,_that.episodes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  List<EpisodeDto> episodes)  $default,) {final _that = this;
switch (_that) {
case _SeasonDto():
return $default(_that.name,_that.episodes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  List<EpisodeDto> episodes)?  $default,) {final _that = this;
switch (_that) {
case _SeasonDto() when $default != null:
return $default(_that.name,_that.episodes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SeasonDto implements SeasonDto {
  const _SeasonDto({required this.name, final  List<EpisodeDto> episodes = const []}): _episodes = episodes;
  factory _SeasonDto.fromJson(Map<String, dynamic> json) => _$SeasonDtoFromJson(json);

@override final  String name;
 final  List<EpisodeDto> _episodes;
@override@JsonKey() List<EpisodeDto> get episodes {
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodes);
}


/// Create a copy of SeasonDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeasonDtoCopyWith<_SeasonDto> get copyWith => __$SeasonDtoCopyWithImpl<_SeasonDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeasonDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeasonDto&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._episodes, _episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_episodes));

@override
String toString() {
  return 'SeasonDto(name: $name, episodes: $episodes)';
}


}

/// @nodoc
abstract mixin class _$SeasonDtoCopyWith<$Res> implements $SeasonDtoCopyWith<$Res> {
  factory _$SeasonDtoCopyWith(_SeasonDto value, $Res Function(_SeasonDto) _then) = __$SeasonDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, List<EpisodeDto> episodes
});




}
/// @nodoc
class __$SeasonDtoCopyWithImpl<$Res>
    implements _$SeasonDtoCopyWith<$Res> {
  __$SeasonDtoCopyWithImpl(this._self, this._then);

  final _SeasonDto _self;
  final $Res Function(_SeasonDto) _then;

/// Create a copy of SeasonDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? episodes = null,}) {
  return _then(_SeasonDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,episodes: null == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<EpisodeDto>,
  ));
}


}


/// @nodoc
mixin _$EpisodeDto {

@JsonKey(name: 'episode_number') int get episodeNumber; String get name; String? get poster;@JsonKey(name: 'air_date') String? get airDate; String? get runtime;@JsonKey(name: 'tvshow_download_links') List<DownloadLinkDto>? get tvshowDownloadLinks;
/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeDtoCopyWith<EpisodeDto> get copyWith => _$EpisodeDtoCopyWithImpl<EpisodeDto>(this as EpisodeDto, _$identity);

  /// Serializes this EpisodeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeDto&&(identical(other.episodeNumber, episodeNumber) || other.episodeNumber == episodeNumber)&&(identical(other.name, name) || other.name == name)&&(identical(other.poster, poster) || other.poster == poster)&&(identical(other.airDate, airDate) || other.airDate == airDate)&&(identical(other.runtime, runtime) || other.runtime == runtime)&&const DeepCollectionEquality().equals(other.tvshowDownloadLinks, tvshowDownloadLinks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,episodeNumber,name,poster,airDate,runtime,const DeepCollectionEquality().hash(tvshowDownloadLinks));

@override
String toString() {
  return 'EpisodeDto(episodeNumber: $episodeNumber, name: $name, poster: $poster, airDate: $airDate, runtime: $runtime, tvshowDownloadLinks: $tvshowDownloadLinks)';
}


}

/// @nodoc
abstract mixin class $EpisodeDtoCopyWith<$Res>  {
  factory $EpisodeDtoCopyWith(EpisodeDto value, $Res Function(EpisodeDto) _then) = _$EpisodeDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'episode_number') int episodeNumber, String name, String? poster,@JsonKey(name: 'air_date') String? airDate, String? runtime,@JsonKey(name: 'tvshow_download_links') List<DownloadLinkDto>? tvshowDownloadLinks
});




}
/// @nodoc
class _$EpisodeDtoCopyWithImpl<$Res>
    implements $EpisodeDtoCopyWith<$Res> {
  _$EpisodeDtoCopyWithImpl(this._self, this._then);

  final EpisodeDto _self;
  final $Res Function(EpisodeDto) _then;

/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodeNumber = null,Object? name = null,Object? poster = freezed,Object? airDate = freezed,Object? runtime = freezed,Object? tvshowDownloadLinks = freezed,}) {
  return _then(_self.copyWith(
episodeNumber: null == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,poster: freezed == poster ? _self.poster : poster // ignore: cast_nullable_to_non_nullable
as String?,airDate: freezed == airDate ? _self.airDate : airDate // ignore: cast_nullable_to_non_nullable
as String?,runtime: freezed == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as String?,tvshowDownloadLinks: freezed == tvshowDownloadLinks ? _self.tvshowDownloadLinks : tvshowDownloadLinks // ignore: cast_nullable_to_non_nullable
as List<DownloadLinkDto>?,
  ));
}

}


/// Adds pattern-matching-related methods to [EpisodeDto].
extension EpisodeDtoPatterns on EpisodeDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeDto value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeDto value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_number')  int episodeNumber,  String name,  String? poster, @JsonKey(name: 'air_date')  String? airDate,  String? runtime, @JsonKey(name: 'tvshow_download_links')  List<DownloadLinkDto>? tvshowDownloadLinks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that.episodeNumber,_that.name,_that.poster,_that.airDate,_that.runtime,_that.tvshowDownloadLinks);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'episode_number')  int episodeNumber,  String name,  String? poster, @JsonKey(name: 'air_date')  String? airDate,  String? runtime, @JsonKey(name: 'tvshow_download_links')  List<DownloadLinkDto>? tvshowDownloadLinks)  $default,) {final _that = this;
switch (_that) {
case _EpisodeDto():
return $default(_that.episodeNumber,_that.name,_that.poster,_that.airDate,_that.runtime,_that.tvshowDownloadLinks);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'episode_number')  int episodeNumber,  String name,  String? poster, @JsonKey(name: 'air_date')  String? airDate,  String? runtime, @JsonKey(name: 'tvshow_download_links')  List<DownloadLinkDto>? tvshowDownloadLinks)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that.episodeNumber,_that.name,_that.poster,_that.airDate,_that.runtime,_that.tvshowDownloadLinks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeDto implements EpisodeDto {
  const _EpisodeDto({@JsonKey(name: 'episode_number') required this.episodeNumber, required this.name, this.poster, @JsonKey(name: 'air_date') this.airDate, this.runtime, @JsonKey(name: 'tvshow_download_links') final  List<DownloadLinkDto>? tvshowDownloadLinks}): _tvshowDownloadLinks = tvshowDownloadLinks;
  factory _EpisodeDto.fromJson(Map<String, dynamic> json) => _$EpisodeDtoFromJson(json);

@override@JsonKey(name: 'episode_number') final  int episodeNumber;
@override final  String name;
@override final  String? poster;
@override@JsonKey(name: 'air_date') final  String? airDate;
@override final  String? runtime;
 final  List<DownloadLinkDto>? _tvshowDownloadLinks;
@override@JsonKey(name: 'tvshow_download_links') List<DownloadLinkDto>? get tvshowDownloadLinks {
  final value = _tvshowDownloadLinks;
  if (value == null) return null;
  if (_tvshowDownloadLinks is EqualUnmodifiableListView) return _tvshowDownloadLinks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeDtoCopyWith<_EpisodeDto> get copyWith => __$EpisodeDtoCopyWithImpl<_EpisodeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeDto&&(identical(other.episodeNumber, episodeNumber) || other.episodeNumber == episodeNumber)&&(identical(other.name, name) || other.name == name)&&(identical(other.poster, poster) || other.poster == poster)&&(identical(other.airDate, airDate) || other.airDate == airDate)&&(identical(other.runtime, runtime) || other.runtime == runtime)&&const DeepCollectionEquality().equals(other._tvshowDownloadLinks, _tvshowDownloadLinks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,episodeNumber,name,poster,airDate,runtime,const DeepCollectionEquality().hash(_tvshowDownloadLinks));

@override
String toString() {
  return 'EpisodeDto(episodeNumber: $episodeNumber, name: $name, poster: $poster, airDate: $airDate, runtime: $runtime, tvshowDownloadLinks: $tvshowDownloadLinks)';
}


}

/// @nodoc
abstract mixin class _$EpisodeDtoCopyWith<$Res> implements $EpisodeDtoCopyWith<$Res> {
  factory _$EpisodeDtoCopyWith(_EpisodeDto value, $Res Function(_EpisodeDto) _then) = __$EpisodeDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'episode_number') int episodeNumber, String name, String? poster,@JsonKey(name: 'air_date') String? airDate, String? runtime,@JsonKey(name: 'tvshow_download_links') List<DownloadLinkDto>? tvshowDownloadLinks
});




}
/// @nodoc
class __$EpisodeDtoCopyWithImpl<$Res>
    implements _$EpisodeDtoCopyWith<$Res> {
  __$EpisodeDtoCopyWithImpl(this._self, this._then);

  final _EpisodeDto _self;
  final $Res Function(_EpisodeDto) _then;

/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodeNumber = null,Object? name = null,Object? poster = freezed,Object? airDate = freezed,Object? runtime = freezed,Object? tvshowDownloadLinks = freezed,}) {
  return _then(_EpisodeDto(
episodeNumber: null == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,poster: freezed == poster ? _self.poster : poster // ignore: cast_nullable_to_non_nullable
as String?,airDate: freezed == airDate ? _self.airDate : airDate // ignore: cast_nullable_to_non_nullable
as String?,runtime: freezed == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as String?,tvshowDownloadLinks: freezed == tvshowDownloadLinks ? _self._tvshowDownloadLinks : tvshowDownloadLinks // ignore: cast_nullable_to_non_nullable
as List<DownloadLinkDto>?,
  ));
}


}

// dart format on
