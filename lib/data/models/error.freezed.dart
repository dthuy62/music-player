// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
DataSourceError _$DataSourceErrorFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'loadAudioFailed':
          return _LoadAudioFailed.fromJson(
            json
          );
                case 'loadLyricsFailed':
          return _LoadLyricsFailed.fromJson(
            json
          );
                case 'audioPlayerFailed':
          return _AudioPlayerFailed.fromJson(
            json
          );
                case 'unknown':
          return _Unknown.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'DataSourceError',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$DataSourceError {

@JsonKey(includeFromJson: false, includeToJson: false) Exception? get exception;
/// Create a copy of DataSourceError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DataSourceErrorCopyWith<DataSourceError> get copyWith => _$DataSourceErrorCopyWithImpl<DataSourceError>(this as DataSourceError, _$identity);

  /// Serializes this DataSourceError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DataSourceError&&(identical(other.exception, exception) || other.exception == exception));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,exception);

@override
String toString() {
  return 'DataSourceError(exception: $exception)';
}


}

/// @nodoc
abstract mixin class $DataSourceErrorCopyWith<$Res>  {
  factory $DataSourceErrorCopyWith(DataSourceError value, $Res Function(DataSourceError) _then) = _$DataSourceErrorCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) Exception? exception
});




}
/// @nodoc
class _$DataSourceErrorCopyWithImpl<$Res>
    implements $DataSourceErrorCopyWith<$Res> {
  _$DataSourceErrorCopyWithImpl(this._self, this._then);

  final DataSourceError _self;
  final $Res Function(DataSourceError) _then;

/// Create a copy of DataSourceError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? exception = freezed,}) {
  return _then(_self.copyWith(
exception: freezed == exception ? _self.exception : exception // ignore: cast_nullable_to_non_nullable
as Exception?,
  ));
}

}


/// Adds pattern-matching-related methods to [DataSourceError].
extension DataSourceErrorPatterns on DataSourceError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadAudioFailed value)?  loadAudioFailed,TResult Function( _LoadLyricsFailed value)?  loadLyricsFailed,TResult Function( _AudioPlayerFailed value)?  audioPlayerFailed,TResult Function( _Unknown value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadAudioFailed() when loadAudioFailed != null:
return loadAudioFailed(_that);case _LoadLyricsFailed() when loadLyricsFailed != null:
return loadLyricsFailed(_that);case _AudioPlayerFailed() when audioPlayerFailed != null:
return audioPlayerFailed(_that);case _Unknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadAudioFailed value)  loadAudioFailed,required TResult Function( _LoadLyricsFailed value)  loadLyricsFailed,required TResult Function( _AudioPlayerFailed value)  audioPlayerFailed,required TResult Function( _Unknown value)  unknown,}){
final _that = this;
switch (_that) {
case _LoadAudioFailed():
return loadAudioFailed(_that);case _LoadLyricsFailed():
return loadLyricsFailed(_that);case _AudioPlayerFailed():
return audioPlayerFailed(_that);case _Unknown():
return unknown(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadAudioFailed value)?  loadAudioFailed,TResult? Function( _LoadLyricsFailed value)?  loadLyricsFailed,TResult? Function( _AudioPlayerFailed value)?  audioPlayerFailed,TResult? Function( _Unknown value)?  unknown,}){
final _that = this;
switch (_that) {
case _LoadAudioFailed() when loadAudioFailed != null:
return loadAudioFailed(_that);case _LoadLyricsFailed() when loadLyricsFailed != null:
return loadLyricsFailed(_that);case _AudioPlayerFailed() when audioPlayerFailed != null:
return audioPlayerFailed(_that);case _Unknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)?  loadAudioFailed,TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)?  loadLyricsFailed,TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)?  audioPlayerFailed,TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadAudioFailed() when loadAudioFailed != null:
return loadAudioFailed(_that.exception);case _LoadLyricsFailed() when loadLyricsFailed != null:
return loadLyricsFailed(_that.exception);case _AudioPlayerFailed() when audioPlayerFailed != null:
return audioPlayerFailed(_that.exception);case _Unknown() when unknown != null:
return unknown(_that.exception);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)  loadAudioFailed,required TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)  loadLyricsFailed,required TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)  audioPlayerFailed,required TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)  unknown,}) {final _that = this;
switch (_that) {
case _LoadAudioFailed():
return loadAudioFailed(_that.exception);case _LoadLyricsFailed():
return loadLyricsFailed(_that.exception);case _AudioPlayerFailed():
return audioPlayerFailed(_that.exception);case _Unknown():
return unknown(_that.exception);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)?  loadAudioFailed,TResult? Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)?  loadLyricsFailed,TResult? Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)?  audioPlayerFailed,TResult? Function(@JsonKey(includeFromJson: false, includeToJson: false)  Exception? exception)?  unknown,}) {final _that = this;
switch (_that) {
case _LoadAudioFailed() when loadAudioFailed != null:
return loadAudioFailed(_that.exception);case _LoadLyricsFailed() when loadLyricsFailed != null:
return loadLyricsFailed(_that.exception);case _AudioPlayerFailed() when audioPlayerFailed != null:
return audioPlayerFailed(_that.exception);case _Unknown() when unknown != null:
return unknown(_that.exception);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoadAudioFailed implements DataSourceError {
  const _LoadAudioFailed({@JsonKey(includeFromJson: false, includeToJson: false) this.exception, final  String? $type}): $type = $type ?? 'loadAudioFailed';
  factory _LoadAudioFailed.fromJson(Map<String, dynamic> json) => _$LoadAudioFailedFromJson(json);

@override@JsonKey(includeFromJson: false, includeToJson: false) final  Exception? exception;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of DataSourceError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadAudioFailedCopyWith<_LoadAudioFailed> get copyWith => __$LoadAudioFailedCopyWithImpl<_LoadAudioFailed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoadAudioFailedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadAudioFailed&&(identical(other.exception, exception) || other.exception == exception));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,exception);

@override
String toString() {
  return 'DataSourceError.loadAudioFailed(exception: $exception)';
}


}

/// @nodoc
abstract mixin class _$LoadAudioFailedCopyWith<$Res> implements $DataSourceErrorCopyWith<$Res> {
  factory _$LoadAudioFailedCopyWith(_LoadAudioFailed value, $Res Function(_LoadAudioFailed) _then) = __$LoadAudioFailedCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) Exception? exception
});




}
/// @nodoc
class __$LoadAudioFailedCopyWithImpl<$Res>
    implements _$LoadAudioFailedCopyWith<$Res> {
  __$LoadAudioFailedCopyWithImpl(this._self, this._then);

  final _LoadAudioFailed _self;
  final $Res Function(_LoadAudioFailed) _then;

/// Create a copy of DataSourceError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? exception = freezed,}) {
  return _then(_LoadAudioFailed(
exception: freezed == exception ? _self.exception : exception // ignore: cast_nullable_to_non_nullable
as Exception?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _LoadLyricsFailed implements DataSourceError {
  const _LoadLyricsFailed({@JsonKey(includeFromJson: false, includeToJson: false) this.exception, final  String? $type}): $type = $type ?? 'loadLyricsFailed';
  factory _LoadLyricsFailed.fromJson(Map<String, dynamic> json) => _$LoadLyricsFailedFromJson(json);

@override@JsonKey(includeFromJson: false, includeToJson: false) final  Exception? exception;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of DataSourceError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadLyricsFailedCopyWith<_LoadLyricsFailed> get copyWith => __$LoadLyricsFailedCopyWithImpl<_LoadLyricsFailed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoadLyricsFailedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadLyricsFailed&&(identical(other.exception, exception) || other.exception == exception));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,exception);

@override
String toString() {
  return 'DataSourceError.loadLyricsFailed(exception: $exception)';
}


}

/// @nodoc
abstract mixin class _$LoadLyricsFailedCopyWith<$Res> implements $DataSourceErrorCopyWith<$Res> {
  factory _$LoadLyricsFailedCopyWith(_LoadLyricsFailed value, $Res Function(_LoadLyricsFailed) _then) = __$LoadLyricsFailedCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) Exception? exception
});




}
/// @nodoc
class __$LoadLyricsFailedCopyWithImpl<$Res>
    implements _$LoadLyricsFailedCopyWith<$Res> {
  __$LoadLyricsFailedCopyWithImpl(this._self, this._then);

  final _LoadLyricsFailed _self;
  final $Res Function(_LoadLyricsFailed) _then;

/// Create a copy of DataSourceError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? exception = freezed,}) {
  return _then(_LoadLyricsFailed(
exception: freezed == exception ? _self.exception : exception // ignore: cast_nullable_to_non_nullable
as Exception?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _AudioPlayerFailed implements DataSourceError {
  const _AudioPlayerFailed({@JsonKey(includeFromJson: false, includeToJson: false) this.exception, final  String? $type}): $type = $type ?? 'audioPlayerFailed';
  factory _AudioPlayerFailed.fromJson(Map<String, dynamic> json) => _$AudioPlayerFailedFromJson(json);

@override@JsonKey(includeFromJson: false, includeToJson: false) final  Exception? exception;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of DataSourceError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioPlayerFailedCopyWith<_AudioPlayerFailed> get copyWith => __$AudioPlayerFailedCopyWithImpl<_AudioPlayerFailed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioPlayerFailedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioPlayerFailed&&(identical(other.exception, exception) || other.exception == exception));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,exception);

@override
String toString() {
  return 'DataSourceError.audioPlayerFailed(exception: $exception)';
}


}

/// @nodoc
abstract mixin class _$AudioPlayerFailedCopyWith<$Res> implements $DataSourceErrorCopyWith<$Res> {
  factory _$AudioPlayerFailedCopyWith(_AudioPlayerFailed value, $Res Function(_AudioPlayerFailed) _then) = __$AudioPlayerFailedCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) Exception? exception
});




}
/// @nodoc
class __$AudioPlayerFailedCopyWithImpl<$Res>
    implements _$AudioPlayerFailedCopyWith<$Res> {
  __$AudioPlayerFailedCopyWithImpl(this._self, this._then);

  final _AudioPlayerFailed _self;
  final $Res Function(_AudioPlayerFailed) _then;

/// Create a copy of DataSourceError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? exception = freezed,}) {
  return _then(_AudioPlayerFailed(
exception: freezed == exception ? _self.exception : exception // ignore: cast_nullable_to_non_nullable
as Exception?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _Unknown implements DataSourceError {
  const _Unknown({@JsonKey(includeFromJson: false, includeToJson: false) this.exception, final  String? $type}): $type = $type ?? 'unknown';
  factory _Unknown.fromJson(Map<String, dynamic> json) => _$UnknownFromJson(json);

@override@JsonKey(includeFromJson: false, includeToJson: false) final  Exception? exception;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of DataSourceError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnknownCopyWith<_Unknown> get copyWith => __$UnknownCopyWithImpl<_Unknown>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnknownToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unknown&&(identical(other.exception, exception) || other.exception == exception));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,exception);

@override
String toString() {
  return 'DataSourceError.unknown(exception: $exception)';
}


}

/// @nodoc
abstract mixin class _$UnknownCopyWith<$Res> implements $DataSourceErrorCopyWith<$Res> {
  factory _$UnknownCopyWith(_Unknown value, $Res Function(_Unknown) _then) = __$UnknownCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) Exception? exception
});




}
/// @nodoc
class __$UnknownCopyWithImpl<$Res>
    implements _$UnknownCopyWith<$Res> {
  __$UnknownCopyWithImpl(this._self, this._then);

  final _Unknown _self;
  final $Res Function(_Unknown) _then;

/// Create a copy of DataSourceError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? exception = freezed,}) {
  return _then(_Unknown(
exception: freezed == exception ? _self.exception : exception // ignore: cast_nullable_to_non_nullable
as Exception?,
  ));
}


}

// dart format on
