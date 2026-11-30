// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_trip_status_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateTripStatusRequest {

 String get status;
/// Create a copy of UpdateTripStatusRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateTripStatusRequestCopyWith<UpdateTripStatusRequest> get copyWith => _$UpdateTripStatusRequestCopyWithImpl<UpdateTripStatusRequest>(this as UpdateTripStatusRequest, _$identity);

  /// Serializes this UpdateTripStatusRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateTripStatusRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateTripStatusRequest&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateTripStatusRequest;
  return Object.hash(runtimeType,_this.status);
}

@override
String toString() {
  final _this = this as UpdateTripStatusRequest;
  return 'UpdateTripStatusRequest(status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $UpdateTripStatusRequestCopyWith<$Res>  {
  factory $UpdateTripStatusRequestCopyWith(UpdateTripStatusRequest value, $Res Function(UpdateTripStatusRequest) _then) = _$UpdateTripStatusRequestCopyWithImpl;
@useResult
$Res call({
 String status
});




}
/// @nodoc
class _$UpdateTripStatusRequestCopyWithImpl<$Res>
    implements $UpdateTripStatusRequestCopyWith<$Res> {
  _$UpdateTripStatusRequestCopyWithImpl(this._self, this._then);

  final UpdateTripStatusRequest _self;
  final $Res Function(UpdateTripStatusRequest) _then;

/// Create a copy of UpdateTripStatusRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,}) {
  return _then(UpdateTripStatusRequest(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateTripStatusRequest].
extension UpdateTripStatusRequestPatterns on UpdateTripStatusRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateTripStatusRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateTripStatusRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateTripStatusRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateTripStatusRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateTripStatusRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateTripStatusRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateTripStatusRequest() when $default != null:
return $default(_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status)  $default,) {final _that = this;
switch (_that) {
case _UpdateTripStatusRequest():
return $default(_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status)?  $default,) {final _that = this;
switch (_that) {
case _UpdateTripStatusRequest() when $default != null:
return $default(_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateTripStatusRequest implements UpdateTripStatusRequest {
  const _UpdateTripStatusRequest({required this.status});
  factory _UpdateTripStatusRequest.fromJson(Map<String, dynamic> json) => _$UpdateTripStatusRequestFromJson(json);

@override final  String status;

/// Create a copy of UpdateTripStatusRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateTripStatusRequestCopyWith<_UpdateTripStatusRequest> get copyWith => __$UpdateTripStatusRequestCopyWithImpl<_UpdateTripStatusRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateTripStatusRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateTripStatusRequest&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'UpdateTripStatusRequest(status: $status)';
}


}

/// @nodoc
abstract mixin class _$UpdateTripStatusRequestCopyWith<$Res> implements $UpdateTripStatusRequestCopyWith<$Res> {
  factory _$UpdateTripStatusRequestCopyWith(_UpdateTripStatusRequest value, $Res Function(_UpdateTripStatusRequest) _then) = __$UpdateTripStatusRequestCopyWithImpl;
@override @useResult
$Res call({
 String status
});




}
/// @nodoc
class __$UpdateTripStatusRequestCopyWithImpl<$Res>
    implements _$UpdateTripStatusRequestCopyWith<$Res> {
  __$UpdateTripStatusRequestCopyWithImpl(this._self, this._then);

  final _UpdateTripStatusRequest _self;
  final $Res Function(_UpdateTripStatusRequest) _then;

/// Create a copy of UpdateTripStatusRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(_UpdateTripStatusRequest(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
