// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApiResponseDto<T> {

 bool get success; String get message; List<T> get data;
/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiResponseDtoCopyWith<T, ApiResponseDto<T>> get copyWith => _$ApiResponseDtoCopyWithImpl<T, ApiResponseDto<T>>(this as ApiResponseDto<T>, _$identity);

  /// Serializes this ApiResponseDto to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT);


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiResponseDto<T>&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ApiResponseDto<$T>(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $ApiResponseDtoCopyWith<T,$Res>  {
  factory $ApiResponseDtoCopyWith(ApiResponseDto<T> value, $Res Function(ApiResponseDto<T>) _then) = _$ApiResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, String message, List<T> data
});




}
/// @nodoc
class _$ApiResponseDtoCopyWithImpl<T,$Res>
    implements $ApiResponseDtoCopyWith<T, $Res> {
  _$ApiResponseDtoCopyWithImpl(this._self, this._then);

  final ApiResponseDto<T> _self;
  final $Res Function(ApiResponseDto<T>) _then;

/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? message = null,Object? data = null,}) {
  return _then(_self.copyWith(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<T>,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiResponseDto].
extension ApiResponseDtoPatterns<T> on ApiResponseDto<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiResponseDto<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiResponseDto<T> value)  $default,){
final _that = this;
switch (_that) {
case _ApiResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiResponseDto<T> value)?  $default,){
final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  String message,  List<T> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  String message,  List<T> data)  $default,) {final _that = this;
switch (_that) {
case _ApiResponseDto():
return $default(_that.success,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  String message,  List<T> data)?  $default,) {final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)

class _ApiResponseDto<T> implements ApiResponseDto<T> {
  const _ApiResponseDto({required this.success, required this.message, required final  List<T> data}): _data = data;
  factory _ApiResponseDto.fromJson(Map<String, dynamic> json,T Function(Object?) fromJsonT) => _$ApiResponseDtoFromJson(json,fromJsonT);

@override final  bool success;
@override final  String message;
 final  List<T> _data;
@override List<T> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiResponseDtoCopyWith<T, _ApiResponseDto<T>> get copyWith => __$ApiResponseDtoCopyWithImpl<T, _ApiResponseDto<T>>(this, _$identity);

@override
Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
  return _$ApiResponseDtoToJson<T>(this, toJsonT);
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiResponseDto<T>&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,message,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'ApiResponseDto<$T>(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ApiResponseDtoCopyWith<T,$Res> implements $ApiResponseDtoCopyWith<T, $Res> {
  factory _$ApiResponseDtoCopyWith(_ApiResponseDto<T> value, $Res Function(_ApiResponseDto<T>) _then) = __$ApiResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, String message, List<T> data
});




}
/// @nodoc
class __$ApiResponseDtoCopyWithImpl<T,$Res>
    implements _$ApiResponseDtoCopyWith<T, $Res> {
  __$ApiResponseDtoCopyWithImpl(this._self, this._then);

  final _ApiResponseDto<T> _self;
  final $Res Function(_ApiResponseDto<T>) _then;

/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? message = null,Object? data = null,}) {
  return _then(_ApiResponseDto<T>(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<T>,
  ));
}


}


/// @nodoc
mixin _$CatalogPaginationDto {

 CatalogLinksDto get links; CatalogMetaDto get meta;
/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogPaginationDtoCopyWith<CatalogPaginationDto> get copyWith => _$CatalogPaginationDtoCopyWithImpl<CatalogPaginationDto>(this as CatalogPaginationDto, _$identity);

  /// Serializes this CatalogPaginationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogPaginationDto&&(identical(other.links, links) || other.links == links)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,links,meta);

@override
String toString() {
  return 'CatalogPaginationDto(links: $links, meta: $meta)';
}


}

/// @nodoc
abstract mixin class $CatalogPaginationDtoCopyWith<$Res>  {
  factory $CatalogPaginationDtoCopyWith(CatalogPaginationDto value, $Res Function(CatalogPaginationDto) _then) = _$CatalogPaginationDtoCopyWithImpl;
@useResult
$Res call({
 CatalogLinksDto links, CatalogMetaDto meta
});


$CatalogLinksDtoCopyWith<$Res> get links;$CatalogMetaDtoCopyWith<$Res> get meta;

}
/// @nodoc
class _$CatalogPaginationDtoCopyWithImpl<$Res>
    implements $CatalogPaginationDtoCopyWith<$Res> {
  _$CatalogPaginationDtoCopyWithImpl(this._self, this._then);

  final CatalogPaginationDto _self;
  final $Res Function(CatalogPaginationDto) _then;

/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? links = null,Object? meta = null,}) {
  return _then(_self.copyWith(
links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as CatalogLinksDto,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as CatalogMetaDto,
  ));
}
/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogLinksDtoCopyWith<$Res> get links {
  
  return $CatalogLinksDtoCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogMetaDtoCopyWith<$Res> get meta {
  
  return $CatalogMetaDtoCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// Adds pattern-matching-related methods to [CatalogPaginationDto].
extension CatalogPaginationDtoPatterns on CatalogPaginationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogPaginationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogPaginationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogPaginationDto value)  $default,){
final _that = this;
switch (_that) {
case _CatalogPaginationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogPaginationDto value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogPaginationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CatalogLinksDto links,  CatalogMetaDto meta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogPaginationDto() when $default != null:
return $default(_that.links,_that.meta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CatalogLinksDto links,  CatalogMetaDto meta)  $default,) {final _that = this;
switch (_that) {
case _CatalogPaginationDto():
return $default(_that.links,_that.meta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CatalogLinksDto links,  CatalogMetaDto meta)?  $default,) {final _that = this;
switch (_that) {
case _CatalogPaginationDto() when $default != null:
return $default(_that.links,_that.meta);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogPaginationDto implements CatalogPaginationDto {
  const _CatalogPaginationDto({required this.links, required this.meta});
  factory _CatalogPaginationDto.fromJson(Map<String, dynamic> json) => _$CatalogPaginationDtoFromJson(json);

@override final  CatalogLinksDto links;
@override final  CatalogMetaDto meta;

/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogPaginationDtoCopyWith<_CatalogPaginationDto> get copyWith => __$CatalogPaginationDtoCopyWithImpl<_CatalogPaginationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogPaginationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogPaginationDto&&(identical(other.links, links) || other.links == links)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,links,meta);

@override
String toString() {
  return 'CatalogPaginationDto(links: $links, meta: $meta)';
}


}

/// @nodoc
abstract mixin class _$CatalogPaginationDtoCopyWith<$Res> implements $CatalogPaginationDtoCopyWith<$Res> {
  factory _$CatalogPaginationDtoCopyWith(_CatalogPaginationDto value, $Res Function(_CatalogPaginationDto) _then) = __$CatalogPaginationDtoCopyWithImpl;
@override @useResult
$Res call({
 CatalogLinksDto links, CatalogMetaDto meta
});


@override $CatalogLinksDtoCopyWith<$Res> get links;@override $CatalogMetaDtoCopyWith<$Res> get meta;

}
/// @nodoc
class __$CatalogPaginationDtoCopyWithImpl<$Res>
    implements _$CatalogPaginationDtoCopyWith<$Res> {
  __$CatalogPaginationDtoCopyWithImpl(this._self, this._then);

  final _CatalogPaginationDto _self;
  final $Res Function(_CatalogPaginationDto) _then;

/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? links = null,Object? meta = null,}) {
  return _then(_CatalogPaginationDto(
links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as CatalogLinksDto,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as CatalogMetaDto,
  ));
}

/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogLinksDtoCopyWith<$Res> get links {
  
  return $CatalogLinksDtoCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogMetaDtoCopyWith<$Res> get meta {
  
  return $CatalogMetaDtoCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// @nodoc
mixin _$CatalogLinksDto {

@JsonKey(required: true) String? get next;@JsonKey(required: true) String? get prev;
/// Create a copy of CatalogLinksDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogLinksDtoCopyWith<CatalogLinksDto> get copyWith => _$CatalogLinksDtoCopyWithImpl<CatalogLinksDto>(this as CatalogLinksDto, _$identity);

  /// Serializes this CatalogLinksDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogLinksDto&&(identical(other.next, next) || other.next == next)&&(identical(other.prev, prev) || other.prev == prev));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,next,prev);

@override
String toString() {
  return 'CatalogLinksDto(next: $next, prev: $prev)';
}


}

/// @nodoc
abstract mixin class $CatalogLinksDtoCopyWith<$Res>  {
  factory $CatalogLinksDtoCopyWith(CatalogLinksDto value, $Res Function(CatalogLinksDto) _then) = _$CatalogLinksDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true) String? next,@JsonKey(required: true) String? prev
});




}
/// @nodoc
class _$CatalogLinksDtoCopyWithImpl<$Res>
    implements $CatalogLinksDtoCopyWith<$Res> {
  _$CatalogLinksDtoCopyWithImpl(this._self, this._then);

  final CatalogLinksDto _self;
  final $Res Function(CatalogLinksDto) _then;

/// Create a copy of CatalogLinksDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? next = freezed,Object? prev = freezed,}) {
  return _then(_self.copyWith(
next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,prev: freezed == prev ? _self.prev : prev // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogLinksDto].
extension CatalogLinksDtoPatterns on CatalogLinksDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogLinksDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogLinksDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogLinksDto value)  $default,){
final _that = this;
switch (_that) {
case _CatalogLinksDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogLinksDto value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogLinksDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true)  String? next, @JsonKey(required: true)  String? prev)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogLinksDto() when $default != null:
return $default(_that.next,_that.prev);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true)  String? next, @JsonKey(required: true)  String? prev)  $default,) {final _that = this;
switch (_that) {
case _CatalogLinksDto():
return $default(_that.next,_that.prev);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true)  String? next, @JsonKey(required: true)  String? prev)?  $default,) {final _that = this;
switch (_that) {
case _CatalogLinksDto() when $default != null:
return $default(_that.next,_that.prev);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogLinksDto implements CatalogLinksDto {
  const _CatalogLinksDto({@JsonKey(required: true) required this.next, @JsonKey(required: true) required this.prev});
  factory _CatalogLinksDto.fromJson(Map<String, dynamic> json) => _$CatalogLinksDtoFromJson(json);

@override@JsonKey(required: true) final  String? next;
@override@JsonKey(required: true) final  String? prev;

/// Create a copy of CatalogLinksDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogLinksDtoCopyWith<_CatalogLinksDto> get copyWith => __$CatalogLinksDtoCopyWithImpl<_CatalogLinksDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogLinksDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogLinksDto&&(identical(other.next, next) || other.next == next)&&(identical(other.prev, prev) || other.prev == prev));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,next,prev);

@override
String toString() {
  return 'CatalogLinksDto(next: $next, prev: $prev)';
}


}

/// @nodoc
abstract mixin class _$CatalogLinksDtoCopyWith<$Res> implements $CatalogLinksDtoCopyWith<$Res> {
  factory _$CatalogLinksDtoCopyWith(_CatalogLinksDto value, $Res Function(_CatalogLinksDto) _then) = __$CatalogLinksDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true) String? next,@JsonKey(required: true) String? prev
});




}
/// @nodoc
class __$CatalogLinksDtoCopyWithImpl<$Res>
    implements _$CatalogLinksDtoCopyWith<$Res> {
  __$CatalogLinksDtoCopyWithImpl(this._self, this._then);

  final _CatalogLinksDto _self;
  final $Res Function(_CatalogLinksDto) _then;

/// Create a copy of CatalogLinksDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? next = freezed,Object? prev = freezed,}) {
  return _then(_CatalogLinksDto(
next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,prev: freezed == prev ? _self.prev : prev // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CatalogMetaDto {

@JsonKey(name: 'current_page') int get currentPage;@JsonKey(name: 'last_page') int get lastPage; int get total;
/// Create a copy of CatalogMetaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogMetaDtoCopyWith<CatalogMetaDto> get copyWith => _$CatalogMetaDtoCopyWithImpl<CatalogMetaDto>(this as CatalogMetaDto, _$identity);

  /// Serializes this CatalogMetaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogMetaDto&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentPage,lastPage,total);

@override
String toString() {
  return 'CatalogMetaDto(currentPage: $currentPage, lastPage: $lastPage, total: $total)';
}


}

/// @nodoc
abstract mixin class $CatalogMetaDtoCopyWith<$Res>  {
  factory $CatalogMetaDtoCopyWith(CatalogMetaDto value, $Res Function(CatalogMetaDto) _then) = _$CatalogMetaDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'current_page') int currentPage,@JsonKey(name: 'last_page') int lastPage, int total
});




}
/// @nodoc
class _$CatalogMetaDtoCopyWithImpl<$Res>
    implements $CatalogMetaDtoCopyWith<$Res> {
  _$CatalogMetaDtoCopyWithImpl(this._self, this._then);

  final CatalogMetaDto _self;
  final $Res Function(CatalogMetaDto) _then;

/// Create a copy of CatalogMetaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPage = null,Object? lastPage = null,Object? total = null,}) {
  return _then(_self.copyWith(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogMetaDto].
extension CatalogMetaDtoPatterns on CatalogMetaDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogMetaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogMetaDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogMetaDto value)  $default,){
final _that = this;
switch (_that) {
case _CatalogMetaDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogMetaDto value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogMetaDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_page')  int currentPage, @JsonKey(name: 'last_page')  int lastPage,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogMetaDto() when $default != null:
return $default(_that.currentPage,_that.lastPage,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_page')  int currentPage, @JsonKey(name: 'last_page')  int lastPage,  int total)  $default,) {final _that = this;
switch (_that) {
case _CatalogMetaDto():
return $default(_that.currentPage,_that.lastPage,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'current_page')  int currentPage, @JsonKey(name: 'last_page')  int lastPage,  int total)?  $default,) {final _that = this;
switch (_that) {
case _CatalogMetaDto() when $default != null:
return $default(_that.currentPage,_that.lastPage,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogMetaDto implements CatalogMetaDto {
  const _CatalogMetaDto({@JsonKey(name: 'current_page') required this.currentPage, @JsonKey(name: 'last_page') required this.lastPage, required this.total});
  factory _CatalogMetaDto.fromJson(Map<String, dynamic> json) => _$CatalogMetaDtoFromJson(json);

@override@JsonKey(name: 'current_page') final  int currentPage;
@override@JsonKey(name: 'last_page') final  int lastPage;
@override final  int total;

/// Create a copy of CatalogMetaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogMetaDtoCopyWith<_CatalogMetaDto> get copyWith => __$CatalogMetaDtoCopyWithImpl<_CatalogMetaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogMetaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogMetaDto&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentPage,lastPage,total);

@override
String toString() {
  return 'CatalogMetaDto(currentPage: $currentPage, lastPage: $lastPage, total: $total)';
}


}

/// @nodoc
abstract mixin class _$CatalogMetaDtoCopyWith<$Res> implements $CatalogMetaDtoCopyWith<$Res> {
  factory _$CatalogMetaDtoCopyWith(_CatalogMetaDto value, $Res Function(_CatalogMetaDto) _then) = __$CatalogMetaDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'current_page') int currentPage,@JsonKey(name: 'last_page') int lastPage, int total
});




}
/// @nodoc
class __$CatalogMetaDtoCopyWithImpl<$Res>
    implements _$CatalogMetaDtoCopyWith<$Res> {
  __$CatalogMetaDtoCopyWithImpl(this._self, this._then);

  final _CatalogMetaDto _self;
  final $Res Function(_CatalogMetaDto) _then;

/// Create a copy of CatalogMetaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPage = null,Object? lastPage = null,Object? total = null,}) {
  return _then(_CatalogMetaDto(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TrendingPaginationDto {

 bool get next;
/// Create a copy of TrendingPaginationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrendingPaginationDtoCopyWith<TrendingPaginationDto> get copyWith => _$TrendingPaginationDtoCopyWithImpl<TrendingPaginationDto>(this as TrendingPaginationDto, _$identity);

  /// Serializes this TrendingPaginationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrendingPaginationDto&&(identical(other.next, next) || other.next == next));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,next);

@override
String toString() {
  return 'TrendingPaginationDto(next: $next)';
}


}

/// @nodoc
abstract mixin class $TrendingPaginationDtoCopyWith<$Res>  {
  factory $TrendingPaginationDtoCopyWith(TrendingPaginationDto value, $Res Function(TrendingPaginationDto) _then) = _$TrendingPaginationDtoCopyWithImpl;
@useResult
$Res call({
 bool next
});




}
/// @nodoc
class _$TrendingPaginationDtoCopyWithImpl<$Res>
    implements $TrendingPaginationDtoCopyWith<$Res> {
  _$TrendingPaginationDtoCopyWithImpl(this._self, this._then);

  final TrendingPaginationDto _self;
  final $Res Function(TrendingPaginationDto) _then;

/// Create a copy of TrendingPaginationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? next = null,}) {
  return _then(_self.copyWith(
next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TrendingPaginationDto].
extension TrendingPaginationDtoPatterns on TrendingPaginationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrendingPaginationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrendingPaginationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrendingPaginationDto value)  $default,){
final _that = this;
switch (_that) {
case _TrendingPaginationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrendingPaginationDto value)?  $default,){
final _that = this;
switch (_that) {
case _TrendingPaginationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool next)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrendingPaginationDto() when $default != null:
return $default(_that.next);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool next)  $default,) {final _that = this;
switch (_that) {
case _TrendingPaginationDto():
return $default(_that.next);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool next)?  $default,) {final _that = this;
switch (_that) {
case _TrendingPaginationDto() when $default != null:
return $default(_that.next);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrendingPaginationDto implements TrendingPaginationDto {
  const _TrendingPaginationDto({required this.next});
  factory _TrendingPaginationDto.fromJson(Map<String, dynamic> json) => _$TrendingPaginationDtoFromJson(json);

@override final  bool next;

/// Create a copy of TrendingPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrendingPaginationDtoCopyWith<_TrendingPaginationDto> get copyWith => __$TrendingPaginationDtoCopyWithImpl<_TrendingPaginationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrendingPaginationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrendingPaginationDto&&(identical(other.next, next) || other.next == next));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,next);

@override
String toString() {
  return 'TrendingPaginationDto(next: $next)';
}


}

/// @nodoc
abstract mixin class _$TrendingPaginationDtoCopyWith<$Res> implements $TrendingPaginationDtoCopyWith<$Res> {
  factory _$TrendingPaginationDtoCopyWith(_TrendingPaginationDto value, $Res Function(_TrendingPaginationDto) _then) = __$TrendingPaginationDtoCopyWithImpl;
@override @useResult
$Res call({
 bool next
});




}
/// @nodoc
class __$TrendingPaginationDtoCopyWithImpl<$Res>
    implements _$TrendingPaginationDtoCopyWith<$Res> {
  __$TrendingPaginationDtoCopyWithImpl(this._self, this._then);

  final _TrendingPaginationDto _self;
  final $Res Function(_TrendingPaginationDto) _then;

/// Create a copy of TrendingPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? next = null,}) {
  return _then(_TrendingPaginationDto(
next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MediaDto {

 int get id; String get title; String get slug; String get year; String get poster; String get rating; String? get resolution;@JsonKey(name: 'is_adult') int get isAdult; List<CategoryDto> get categories; int? get seasons; String get type; int get homietv; int get ysflix;
/// Create a copy of MediaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaDtoCopyWith<MediaDto> get copyWith => _$MediaDtoCopyWithImpl<MediaDto>(this as MediaDto, _$identity);

  /// Serializes this MediaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.year, year) || other.year == year)&&(identical(other.poster, poster) || other.poster == poster)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.resolution, resolution) || other.resolution == resolution)&&(identical(other.isAdult, isAdult) || other.isAdult == isAdult)&&const DeepCollectionEquality().equals(other.categories, categories)&&(identical(other.seasons, seasons) || other.seasons == seasons)&&(identical(other.type, type) || other.type == type)&&(identical(other.homietv, homietv) || other.homietv == homietv)&&(identical(other.ysflix, ysflix) || other.ysflix == ysflix));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,slug,year,poster,rating,resolution,isAdult,const DeepCollectionEquality().hash(categories),seasons,type,homietv,ysflix);

@override
String toString() {
  return 'MediaDto(id: $id, title: $title, slug: $slug, year: $year, poster: $poster, rating: $rating, resolution: $resolution, isAdult: $isAdult, categories: $categories, seasons: $seasons, type: $type, homietv: $homietv, ysflix: $ysflix)';
}


}

/// @nodoc
abstract mixin class $MediaDtoCopyWith<$Res>  {
  factory $MediaDtoCopyWith(MediaDto value, $Res Function(MediaDto) _then) = _$MediaDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, String slug, String year, String poster, String rating, String? resolution,@JsonKey(name: 'is_adult') int isAdult, List<CategoryDto> categories, int? seasons, String type, int homietv, int ysflix
});




}
/// @nodoc
class _$MediaDtoCopyWithImpl<$Res>
    implements $MediaDtoCopyWith<$Res> {
  _$MediaDtoCopyWithImpl(this._self, this._then);

  final MediaDto _self;
  final $Res Function(MediaDto) _then;

/// Create a copy of MediaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? slug = null,Object? year = null,Object? poster = null,Object? rating = null,Object? resolution = freezed,Object? isAdult = null,Object? categories = null,Object? seasons = freezed,Object? type = null,Object? homietv = null,Object? ysflix = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String,poster: null == poster ? _self.poster : poster // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as String,resolution: freezed == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String?,isAdult: null == isAdult ? _self.isAdult : isAdult // ignore: cast_nullable_to_non_nullable
as int,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryDto>,seasons: freezed == seasons ? _self.seasons : seasons // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,homietv: null == homietv ? _self.homietv : homietv // ignore: cast_nullable_to_non_nullable
as int,ysflix: null == ysflix ? _self.ysflix : ysflix // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaDto].
extension MediaDtoPatterns on MediaDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaDto value)  $default,){
final _that = this;
switch (_that) {
case _MediaDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaDto value)?  $default,){
final _that = this;
switch (_that) {
case _MediaDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String slug,  String year,  String poster,  String rating,  String? resolution, @JsonKey(name: 'is_adult')  int isAdult,  List<CategoryDto> categories,  int? seasons,  String type,  int homietv,  int ysflix)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaDto() when $default != null:
return $default(_that.id,_that.title,_that.slug,_that.year,_that.poster,_that.rating,_that.resolution,_that.isAdult,_that.categories,_that.seasons,_that.type,_that.homietv,_that.ysflix);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String slug,  String year,  String poster,  String rating,  String? resolution, @JsonKey(name: 'is_adult')  int isAdult,  List<CategoryDto> categories,  int? seasons,  String type,  int homietv,  int ysflix)  $default,) {final _that = this;
switch (_that) {
case _MediaDto():
return $default(_that.id,_that.title,_that.slug,_that.year,_that.poster,_that.rating,_that.resolution,_that.isAdult,_that.categories,_that.seasons,_that.type,_that.homietv,_that.ysflix);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String slug,  String year,  String poster,  String rating,  String? resolution, @JsonKey(name: 'is_adult')  int isAdult,  List<CategoryDto> categories,  int? seasons,  String type,  int homietv,  int ysflix)?  $default,) {final _that = this;
switch (_that) {
case _MediaDto() when $default != null:
return $default(_that.id,_that.title,_that.slug,_that.year,_that.poster,_that.rating,_that.resolution,_that.isAdult,_that.categories,_that.seasons,_that.type,_that.homietv,_that.ysflix);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaDto implements MediaDto {
  const _MediaDto({required this.id, required this.title, required this.slug, required this.year, required this.poster, required this.rating, this.resolution, @JsonKey(name: 'is_adult') required this.isAdult, required final  List<CategoryDto> categories, this.seasons, required this.type, required this.homietv, required this.ysflix}): _categories = categories;
  factory _MediaDto.fromJson(Map<String, dynamic> json) => _$MediaDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  String slug;
@override final  String year;
@override final  String poster;
@override final  String rating;
@override final  String? resolution;
@override@JsonKey(name: 'is_adult') final  int isAdult;
 final  List<CategoryDto> _categories;
@override List<CategoryDto> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  int? seasons;
@override final  String type;
@override final  int homietv;
@override final  int ysflix;

/// Create a copy of MediaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaDtoCopyWith<_MediaDto> get copyWith => __$MediaDtoCopyWithImpl<_MediaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.year, year) || other.year == year)&&(identical(other.poster, poster) || other.poster == poster)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.resolution, resolution) || other.resolution == resolution)&&(identical(other.isAdult, isAdult) || other.isAdult == isAdult)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.seasons, seasons) || other.seasons == seasons)&&(identical(other.type, type) || other.type == type)&&(identical(other.homietv, homietv) || other.homietv == homietv)&&(identical(other.ysflix, ysflix) || other.ysflix == ysflix));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,slug,year,poster,rating,resolution,isAdult,const DeepCollectionEquality().hash(_categories),seasons,type,homietv,ysflix);

@override
String toString() {
  return 'MediaDto(id: $id, title: $title, slug: $slug, year: $year, poster: $poster, rating: $rating, resolution: $resolution, isAdult: $isAdult, categories: $categories, seasons: $seasons, type: $type, homietv: $homietv, ysflix: $ysflix)';
}


}

/// @nodoc
abstract mixin class _$MediaDtoCopyWith<$Res> implements $MediaDtoCopyWith<$Res> {
  factory _$MediaDtoCopyWith(_MediaDto value, $Res Function(_MediaDto) _then) = __$MediaDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String slug, String year, String poster, String rating, String? resolution,@JsonKey(name: 'is_adult') int isAdult, List<CategoryDto> categories, int? seasons, String type, int homietv, int ysflix
});




}
/// @nodoc
class __$MediaDtoCopyWithImpl<$Res>
    implements _$MediaDtoCopyWith<$Res> {
  __$MediaDtoCopyWithImpl(this._self, this._then);

  final _MediaDto _self;
  final $Res Function(_MediaDto) _then;

/// Create a copy of MediaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? slug = null,Object? year = null,Object? poster = null,Object? rating = null,Object? resolution = freezed,Object? isAdult = null,Object? categories = null,Object? seasons = freezed,Object? type = null,Object? homietv = null,Object? ysflix = null,}) {
  return _then(_MediaDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String,poster: null == poster ? _self.poster : poster // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as String,resolution: freezed == resolution ? _self.resolution : resolution // ignore: cast_nullable_to_non_nullable
as String?,isAdult: null == isAdult ? _self.isAdult : isAdult // ignore: cast_nullable_to_non_nullable
as int,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryDto>,seasons: freezed == seasons ? _self.seasons : seasons // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,homietv: null == homietv ? _self.homietv : homietv // ignore: cast_nullable_to_non_nullable
as int,ysflix: null == ysflix ? _self.ysflix : ysflix // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CategoryDto {

 int get id;@JsonKey(name: 'tmdb_genre_id') int get tmdbGenreId; String get name;
/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryDtoCopyWith<CategoryDto> get copyWith => _$CategoryDtoCopyWithImpl<CategoryDto>(this as CategoryDto, _$identity);

  /// Serializes this CategoryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tmdbGenreId, tmdbGenreId) || other.tmdbGenreId == tmdbGenreId)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tmdbGenreId,name);

@override
String toString() {
  return 'CategoryDto(id: $id, tmdbGenreId: $tmdbGenreId, name: $name)';
}


}

/// @nodoc
abstract mixin class $CategoryDtoCopyWith<$Res>  {
  factory $CategoryDtoCopyWith(CategoryDto value, $Res Function(CategoryDto) _then) = _$CategoryDtoCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'tmdb_genre_id') int tmdbGenreId, String name
});




}
/// @nodoc
class _$CategoryDtoCopyWithImpl<$Res>
    implements $CategoryDtoCopyWith<$Res> {
  _$CategoryDtoCopyWithImpl(this._self, this._then);

  final CategoryDto _self;
  final $Res Function(CategoryDto) _then;

/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tmdbGenreId = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tmdbGenreId: null == tmdbGenreId ? _self.tmdbGenreId : tmdbGenreId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryDto].
extension CategoryDtoPatterns on CategoryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryDto value)  $default,){
final _that = this;
switch (_that) {
case _CategoryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryDto value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'tmdb_genre_id')  int tmdbGenreId,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryDto() when $default != null:
return $default(_that.id,_that.tmdbGenreId,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'tmdb_genre_id')  int tmdbGenreId,  String name)  $default,) {final _that = this;
switch (_that) {
case _CategoryDto():
return $default(_that.id,_that.tmdbGenreId,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'tmdb_genre_id')  int tmdbGenreId,  String name)?  $default,) {final _that = this;
switch (_that) {
case _CategoryDto() when $default != null:
return $default(_that.id,_that.tmdbGenreId,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryDto implements CategoryDto {
  const _CategoryDto({required this.id, @JsonKey(name: 'tmdb_genre_id') required this.tmdbGenreId, required this.name});
  factory _CategoryDto.fromJson(Map<String, dynamic> json) => _$CategoryDtoFromJson(json);

@override final  int id;
@override@JsonKey(name: 'tmdb_genre_id') final  int tmdbGenreId;
@override final  String name;

/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryDtoCopyWith<_CategoryDto> get copyWith => __$CategoryDtoCopyWithImpl<_CategoryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tmdbGenreId, tmdbGenreId) || other.tmdbGenreId == tmdbGenreId)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tmdbGenreId,name);

@override
String toString() {
  return 'CategoryDto(id: $id, tmdbGenreId: $tmdbGenreId, name: $name)';
}


}

/// @nodoc
abstract mixin class _$CategoryDtoCopyWith<$Res> implements $CategoryDtoCopyWith<$Res> {
  factory _$CategoryDtoCopyWith(_CategoryDto value, $Res Function(_CategoryDto) _then) = __$CategoryDtoCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'tmdb_genre_id') int tmdbGenreId, String name
});




}
/// @nodoc
class __$CategoryDtoCopyWithImpl<$Res>
    implements _$CategoryDtoCopyWith<$Res> {
  __$CategoryDtoCopyWithImpl(this._self, this._then);

  final _CategoryDto _self;
  final $Res Function(_CategoryDto) _then;

/// Create a copy of CategoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tmdbGenreId = null,Object? name = null,}) {
  return _then(_CategoryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tmdbGenreId: null == tmdbGenreId ? _self.tmdbGenreId : tmdbGenreId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$NamedFilterDto {

 int get id; String get name;@JsonKey(name: 'movies_count') int? get moviesCount;@JsonKey(name: 'tv_shows_count') int? get tvShowsCount;
/// Create a copy of NamedFilterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamedFilterDtoCopyWith<NamedFilterDto> get copyWith => _$NamedFilterDtoCopyWithImpl<NamedFilterDto>(this as NamedFilterDto, _$identity);

  /// Serializes this NamedFilterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NamedFilterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.moviesCount, moviesCount) || other.moviesCount == moviesCount)&&(identical(other.tvShowsCount, tvShowsCount) || other.tvShowsCount == tvShowsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,moviesCount,tvShowsCount);

@override
String toString() {
  return 'NamedFilterDto(id: $id, name: $name, moviesCount: $moviesCount, tvShowsCount: $tvShowsCount)';
}


}

/// @nodoc
abstract mixin class $NamedFilterDtoCopyWith<$Res>  {
  factory $NamedFilterDtoCopyWith(NamedFilterDto value, $Res Function(NamedFilterDto) _then) = _$NamedFilterDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'movies_count') int? moviesCount,@JsonKey(name: 'tv_shows_count') int? tvShowsCount
});




}
/// @nodoc
class _$NamedFilterDtoCopyWithImpl<$Res>
    implements $NamedFilterDtoCopyWith<$Res> {
  _$NamedFilterDtoCopyWithImpl(this._self, this._then);

  final NamedFilterDto _self;
  final $Res Function(NamedFilterDto) _then;

/// Create a copy of NamedFilterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? moviesCount = freezed,Object? tvShowsCount = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,moviesCount: freezed == moviesCount ? _self.moviesCount : moviesCount // ignore: cast_nullable_to_non_nullable
as int?,tvShowsCount: freezed == tvShowsCount ? _self.tvShowsCount : tvShowsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [NamedFilterDto].
extension NamedFilterDtoPatterns on NamedFilterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NamedFilterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NamedFilterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NamedFilterDto value)  $default,){
final _that = this;
switch (_that) {
case _NamedFilterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NamedFilterDto value)?  $default,){
final _that = this;
switch (_that) {
case _NamedFilterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'movies_count')  int? moviesCount, @JsonKey(name: 'tv_shows_count')  int? tvShowsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NamedFilterDto() when $default != null:
return $default(_that.id,_that.name,_that.moviesCount,_that.tvShowsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'movies_count')  int? moviesCount, @JsonKey(name: 'tv_shows_count')  int? tvShowsCount)  $default,) {final _that = this;
switch (_that) {
case _NamedFilterDto():
return $default(_that.id,_that.name,_that.moviesCount,_that.tvShowsCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'movies_count')  int? moviesCount, @JsonKey(name: 'tv_shows_count')  int? tvShowsCount)?  $default,) {final _that = this;
switch (_that) {
case _NamedFilterDto() when $default != null:
return $default(_that.id,_that.name,_that.moviesCount,_that.tvShowsCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NamedFilterDto implements NamedFilterDto {
  const _NamedFilterDto({required this.id, required this.name, @JsonKey(name: 'movies_count') this.moviesCount, @JsonKey(name: 'tv_shows_count') this.tvShowsCount});
  factory _NamedFilterDto.fromJson(Map<String, dynamic> json) => _$NamedFilterDtoFromJson(json);

@override final  int id;
@override final  String name;
@override@JsonKey(name: 'movies_count') final  int? moviesCount;
@override@JsonKey(name: 'tv_shows_count') final  int? tvShowsCount;

/// Create a copy of NamedFilterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NamedFilterDtoCopyWith<_NamedFilterDto> get copyWith => __$NamedFilterDtoCopyWithImpl<_NamedFilterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NamedFilterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NamedFilterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.moviesCount, moviesCount) || other.moviesCount == moviesCount)&&(identical(other.tvShowsCount, tvShowsCount) || other.tvShowsCount == tvShowsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,moviesCount,tvShowsCount);

@override
String toString() {
  return 'NamedFilterDto(id: $id, name: $name, moviesCount: $moviesCount, tvShowsCount: $tvShowsCount)';
}


}

/// @nodoc
abstract mixin class _$NamedFilterDtoCopyWith<$Res> implements $NamedFilterDtoCopyWith<$Res> {
  factory _$NamedFilterDtoCopyWith(_NamedFilterDto value, $Res Function(_NamedFilterDto) _then) = __$NamedFilterDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'movies_count') int? moviesCount,@JsonKey(name: 'tv_shows_count') int? tvShowsCount
});




}
/// @nodoc
class __$NamedFilterDtoCopyWithImpl<$Res>
    implements _$NamedFilterDtoCopyWith<$Res> {
  __$NamedFilterDtoCopyWithImpl(this._self, this._then);

  final _NamedFilterDto _self;
  final $Res Function(_NamedFilterDto) _then;

/// Create a copy of NamedFilterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? moviesCount = freezed,Object? tvShowsCount = freezed,}) {
  return _then(_NamedFilterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,moviesCount: freezed == moviesCount ? _self.moviesCount : moviesCount // ignore: cast_nullable_to_non_nullable
as int?,tvShowsCount: freezed == tvShowsCount ? _self.tvShowsCount : tvShowsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$YearFilterDto {

 String get year;@JsonKey(name: 'movies_count') int? get moviesCount;@JsonKey(name: 'tv_shows_count') int? get tvShowsCount;
/// Create a copy of YearFilterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$YearFilterDtoCopyWith<YearFilterDto> get copyWith => _$YearFilterDtoCopyWithImpl<YearFilterDto>(this as YearFilterDto, _$identity);

  /// Serializes this YearFilterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YearFilterDto&&(identical(other.year, year) || other.year == year)&&(identical(other.moviesCount, moviesCount) || other.moviesCount == moviesCount)&&(identical(other.tvShowsCount, tvShowsCount) || other.tvShowsCount == tvShowsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,moviesCount,tvShowsCount);

@override
String toString() {
  return 'YearFilterDto(year: $year, moviesCount: $moviesCount, tvShowsCount: $tvShowsCount)';
}


}

/// @nodoc
abstract mixin class $YearFilterDtoCopyWith<$Res>  {
  factory $YearFilterDtoCopyWith(YearFilterDto value, $Res Function(YearFilterDto) _then) = _$YearFilterDtoCopyWithImpl;
@useResult
$Res call({
 String year,@JsonKey(name: 'movies_count') int? moviesCount,@JsonKey(name: 'tv_shows_count') int? tvShowsCount
});




}
/// @nodoc
class _$YearFilterDtoCopyWithImpl<$Res>
    implements $YearFilterDtoCopyWith<$Res> {
  _$YearFilterDtoCopyWithImpl(this._self, this._then);

  final YearFilterDto _self;
  final $Res Function(YearFilterDto) _then;

/// Create a copy of YearFilterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? moviesCount = freezed,Object? tvShowsCount = freezed,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String,moviesCount: freezed == moviesCount ? _self.moviesCount : moviesCount // ignore: cast_nullable_to_non_nullable
as int?,tvShowsCount: freezed == tvShowsCount ? _self.tvShowsCount : tvShowsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [YearFilterDto].
extension YearFilterDtoPatterns on YearFilterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _YearFilterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _YearFilterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _YearFilterDto value)  $default,){
final _that = this;
switch (_that) {
case _YearFilterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _YearFilterDto value)?  $default,){
final _that = this;
switch (_that) {
case _YearFilterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String year, @JsonKey(name: 'movies_count')  int? moviesCount, @JsonKey(name: 'tv_shows_count')  int? tvShowsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _YearFilterDto() when $default != null:
return $default(_that.year,_that.moviesCount,_that.tvShowsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String year, @JsonKey(name: 'movies_count')  int? moviesCount, @JsonKey(name: 'tv_shows_count')  int? tvShowsCount)  $default,) {final _that = this;
switch (_that) {
case _YearFilterDto():
return $default(_that.year,_that.moviesCount,_that.tvShowsCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String year, @JsonKey(name: 'movies_count')  int? moviesCount, @JsonKey(name: 'tv_shows_count')  int? tvShowsCount)?  $default,) {final _that = this;
switch (_that) {
case _YearFilterDto() when $default != null:
return $default(_that.year,_that.moviesCount,_that.tvShowsCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _YearFilterDto implements YearFilterDto {
  const _YearFilterDto({required this.year, @JsonKey(name: 'movies_count') this.moviesCount, @JsonKey(name: 'tv_shows_count') this.tvShowsCount});
  factory _YearFilterDto.fromJson(Map<String, dynamic> json) => _$YearFilterDtoFromJson(json);

@override final  String year;
@override@JsonKey(name: 'movies_count') final  int? moviesCount;
@override@JsonKey(name: 'tv_shows_count') final  int? tvShowsCount;

/// Create a copy of YearFilterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$YearFilterDtoCopyWith<_YearFilterDto> get copyWith => __$YearFilterDtoCopyWithImpl<_YearFilterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$YearFilterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _YearFilterDto&&(identical(other.year, year) || other.year == year)&&(identical(other.moviesCount, moviesCount) || other.moviesCount == moviesCount)&&(identical(other.tvShowsCount, tvShowsCount) || other.tvShowsCount == tvShowsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,moviesCount,tvShowsCount);

@override
String toString() {
  return 'YearFilterDto(year: $year, moviesCount: $moviesCount, tvShowsCount: $tvShowsCount)';
}


}

/// @nodoc
abstract mixin class _$YearFilterDtoCopyWith<$Res> implements $YearFilterDtoCopyWith<$Res> {
  factory _$YearFilterDtoCopyWith(_YearFilterDto value, $Res Function(_YearFilterDto) _then) = __$YearFilterDtoCopyWithImpl;
@override @useResult
$Res call({
 String year,@JsonKey(name: 'movies_count') int? moviesCount,@JsonKey(name: 'tv_shows_count') int? tvShowsCount
});




}
/// @nodoc
class __$YearFilterDtoCopyWithImpl<$Res>
    implements _$YearFilterDtoCopyWith<$Res> {
  __$YearFilterDtoCopyWithImpl(this._self, this._then);

  final _YearFilterDto _self;
  final $Res Function(_YearFilterDto) _then;

/// Create a copy of YearFilterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? moviesCount = freezed,Object? tvShowsCount = freezed,}) {
  return _then(_YearFilterDto(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as String,moviesCount: freezed == moviesCount ? _self.moviesCount : moviesCount // ignore: cast_nullable_to_non_nullable
as int?,tvShowsCount: freezed == tvShowsCount ? _self.tvShowsCount : tvShowsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
