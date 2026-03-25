// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lyric_word.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LyricWord {

 String get text; int get startMs; int get endMs;
/// Create a copy of LyricWord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LyricWordCopyWith<LyricWord> get copyWith => _$LyricWordCopyWithImpl<LyricWord>(this as LyricWord, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LyricWord&&(identical(other.text, text) || other.text == text)&&(identical(other.startMs, startMs) || other.startMs == startMs)&&(identical(other.endMs, endMs) || other.endMs == endMs));
}


@override
int get hashCode => Object.hash(runtimeType,text,startMs,endMs);

@override
String toString() {
  return 'LyricWord(text: $text, startMs: $startMs, endMs: $endMs)';
}


}

/// @nodoc
abstract mixin class $LyricWordCopyWith<$Res>  {
  factory $LyricWordCopyWith(LyricWord value, $Res Function(LyricWord) _then) = _$LyricWordCopyWithImpl;
@useResult
$Res call({
 String text, int startMs, int endMs
});




}
/// @nodoc
class _$LyricWordCopyWithImpl<$Res>
    implements $LyricWordCopyWith<$Res> {
  _$LyricWordCopyWithImpl(this._self, this._then);

  final LyricWord _self;
  final $Res Function(LyricWord) _then;

/// Create a copy of LyricWord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? startMs = null,Object? endMs = null,}) {
  return _then(_self.copyWith(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,startMs: null == startMs ? _self.startMs : startMs // ignore: cast_nullable_to_non_nullable
as int,endMs: null == endMs ? _self.endMs : endMs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LyricWord].
extension LyricWordPatterns on LyricWord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LyricWord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LyricWord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LyricWord value)  $default,){
final _that = this;
switch (_that) {
case _LyricWord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LyricWord value)?  $default,){
final _that = this;
switch (_that) {
case _LyricWord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  int startMs,  int endMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LyricWord() when $default != null:
return $default(_that.text,_that.startMs,_that.endMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  int startMs,  int endMs)  $default,) {final _that = this;
switch (_that) {
case _LyricWord():
return $default(_that.text,_that.startMs,_that.endMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  int startMs,  int endMs)?  $default,) {final _that = this;
switch (_that) {
case _LyricWord() when $default != null:
return $default(_that.text,_that.startMs,_that.endMs);case _:
  return null;

}
}

}

/// @nodoc


class _LyricWord implements LyricWord {
  const _LyricWord({required this.text, required this.startMs, required this.endMs});
  

@override final  String text;
@override final  int startMs;
@override final  int endMs;

/// Create a copy of LyricWord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LyricWordCopyWith<_LyricWord> get copyWith => __$LyricWordCopyWithImpl<_LyricWord>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LyricWord&&(identical(other.text, text) || other.text == text)&&(identical(other.startMs, startMs) || other.startMs == startMs)&&(identical(other.endMs, endMs) || other.endMs == endMs));
}


@override
int get hashCode => Object.hash(runtimeType,text,startMs,endMs);

@override
String toString() {
  return 'LyricWord(text: $text, startMs: $startMs, endMs: $endMs)';
}


}

/// @nodoc
abstract mixin class _$LyricWordCopyWith<$Res> implements $LyricWordCopyWith<$Res> {
  factory _$LyricWordCopyWith(_LyricWord value, $Res Function(_LyricWord) _then) = __$LyricWordCopyWithImpl;
@override @useResult
$Res call({
 String text, int startMs, int endMs
});




}
/// @nodoc
class __$LyricWordCopyWithImpl<$Res>
    implements _$LyricWordCopyWith<$Res> {
  __$LyricWordCopyWithImpl(this._self, this._then);

  final _LyricWord _self;
  final $Res Function(_LyricWord) _then;

/// Create a copy of LyricWord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? startMs = null,Object? endMs = null,}) {
  return _then(_LyricWord(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,startMs: null == startMs ? _self.startMs : startMs // ignore: cast_nullable_to_non_nullable
as int,endMs: null == endMs ? _self.endMs : endMs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
