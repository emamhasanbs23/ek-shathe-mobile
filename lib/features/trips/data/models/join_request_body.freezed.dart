// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'join_request_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JoinRequestBody {

 String? get message;
/// Create a copy of JoinRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinRequestBodyCopyWith<JoinRequestBody> get copyWith => _$JoinRequestBodyCopyWithImpl<JoinRequestBody>(this as JoinRequestBody, _$identity);

  /// Serializes this JoinRequestBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as JoinRequestBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinRequestBody&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as JoinRequestBody;
  return Object.hash(runtimeType,_this.message);
}

@override
String toString() {
  final _this = this as JoinRequestBody;
  return 'JoinRequestBody(message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $JoinRequestBodyCopyWith<$Res>  {
  factory $JoinRequestBodyCopyWith(JoinRequestBody value, $Res Function(JoinRequestBody) _then) = _$JoinRequestBodyCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class _$JoinRequestBodyCopyWithImpl<$Res>
    implements $JoinRequestBodyCopyWith<$Res> {
  _$JoinRequestBodyCopyWithImpl(this._self, this._then);

  final JoinRequestBody _self;
  final $Res Function(JoinRequestBody) _then;

/// Create a copy of JoinRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = freezed,}) {
  return _then(JoinRequestBody(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [JoinRequestBody].
extension JoinRequestBodyPatterns on JoinRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JoinRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JoinRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JoinRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _JoinRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JoinRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _JoinRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JoinRequestBody() when $default != null:
return $default(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? message)  $default,) {final _that = this;
switch (_that) {
case _JoinRequestBody():
return $default(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? message)?  $default,) {final _that = this;
switch (_that) {
case _JoinRequestBody() when $default != null:
return $default(_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JoinRequestBody implements JoinRequestBody {
  const _JoinRequestBody({this.message});
  factory _JoinRequestBody.fromJson(Map<String, dynamic> json) => _$JoinRequestBodyFromJson(json);

@override final  String? message;

/// Create a copy of JoinRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinRequestBodyCopyWith<_JoinRequestBody> get copyWith => __$JoinRequestBodyCopyWithImpl<_JoinRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JoinRequestBodyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinRequestBody&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'JoinRequestBody(message: $message)';
}


}

/// @nodoc
abstract mixin class _$JoinRequestBodyCopyWith<$Res> implements $JoinRequestBodyCopyWith<$Res> {
  factory _$JoinRequestBodyCopyWith(_JoinRequestBody value, $Res Function(_JoinRequestBody) _then) = __$JoinRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String? message
});




}
/// @nodoc
class __$JoinRequestBodyCopyWithImpl<$Res>
    implements _$JoinRequestBodyCopyWith<$Res> {
  __$JoinRequestBodyCopyWithImpl(this._self, this._then);

  final _JoinRequestBody _self;
  final $Res Function(_JoinRequestBody) _then;

/// Create a copy of JoinRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(_JoinRequestBody(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
