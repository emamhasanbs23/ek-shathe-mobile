// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_responses.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TripResponse {

 bool? get success; String? get message; TripDto? get data;
/// Create a copy of TripResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripResponseCopyWith<TripResponse> get copyWith => _$TripResponseCopyWithImpl<TripResponse>(this as TripResponse, _$identity);

  /// Serializes this TripResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TripResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TripResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as TripResponse;
  return 'TripResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $TripResponseCopyWith<$Res>  {
  factory $TripResponseCopyWith(TripResponse value, $Res Function(TripResponse) _then) = _$TripResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, TripDto? data
});


$TripDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$TripResponseCopyWithImpl<$Res>
    implements $TripResponseCopyWith<$Res> {
  _$TripResponseCopyWithImpl(this._self, this._then);

  final TripResponse _self;
  final $Res Function(TripResponse) _then;

/// Create a copy of TripResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(TripResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as TripDto?,
  ));
}
/// Create a copy of TripResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $TripDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [TripResponse].
extension TripResponsePatterns on TripResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripResponse value)  $default,){
final _that = this;
switch (_that) {
case _TripResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TripResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  TripDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  TripDto? data)  $default,) {final _that = this;
switch (_that) {
case _TripResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  TripDto? data)?  $default,) {final _that = this;
switch (_that) {
case _TripResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripResponse implements TripResponse {
  const _TripResponse({this.success, this.message, this.data});
  factory _TripResponse.fromJson(Map<String, dynamic> json) => _$TripResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  TripDto? data;

/// Create a copy of TripResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripResponseCopyWith<_TripResponse> get copyWith => __$TripResponseCopyWithImpl<_TripResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'TripResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$TripResponseCopyWith<$Res> implements $TripResponseCopyWith<$Res> {
  factory _$TripResponseCopyWith(_TripResponse value, $Res Function(_TripResponse) _then) = __$TripResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, TripDto? data
});


@override $TripDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$TripResponseCopyWithImpl<$Res>
    implements _$TripResponseCopyWith<$Res> {
  __$TripResponseCopyWithImpl(this._self, this._then);

  final _TripResponse _self;
  final $Res Function(_TripResponse) _then;

/// Create a copy of TripResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_TripResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as TripDto?,
  ));
}

/// Create a copy of TripResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $TripDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$TripListResponse {

 bool? get success; String? get message; List<TripDto> get data;
/// Create a copy of TripListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripListResponseCopyWith<TripListResponse> get copyWith => _$TripListResponseCopyWithImpl<TripListResponse>(this as TripListResponse, _$identity);

  /// Serializes this TripListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TripListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripListResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TripListResponse;
  return Object.hash(runtimeType,_this.success,_this.message,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as TripListResponse;
  return 'TripListResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $TripListResponseCopyWith<$Res>  {
  factory $TripListResponseCopyWith(TripListResponse value, $Res Function(TripListResponse) _then) = _$TripListResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, List<TripDto> data
});




}
/// @nodoc
class _$TripListResponseCopyWithImpl<$Res>
    implements $TripListResponseCopyWith<$Res> {
  _$TripListResponseCopyWithImpl(this._self, this._then);

  final TripListResponse _self;
  final $Res Function(TripListResponse) _then;

/// Create a copy of TripListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(TripListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<TripDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [TripListResponse].
extension TripListResponsePatterns on TripListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripListResponse value)  $default,){
final _that = this;
switch (_that) {
case _TripListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TripListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<TripDto> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<TripDto> data)  $default,) {final _that = this;
switch (_that) {
case _TripListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  List<TripDto> data)?  $default,) {final _that = this;
switch (_that) {
case _TripListResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripListResponse implements TripListResponse {
  const _TripListResponse({this.success, this.message,  List<TripDto> data = const []}): _data = data;
  factory _TripListResponse.fromJson(Map<String, dynamic> json) => _$TripListResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
 final  List<TripDto> _data;
@override@JsonKey() List<TripDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of TripListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripListResponseCopyWith<_TripListResponse> get copyWith => __$TripListResponseCopyWithImpl<_TripListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripListResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'TripListResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$TripListResponseCopyWith<$Res> implements $TripListResponseCopyWith<$Res> {
  factory _$TripListResponseCopyWith(_TripListResponse value, $Res Function(_TripListResponse) _then) = __$TripListResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, List<TripDto> data
});




}
/// @nodoc
class __$TripListResponseCopyWithImpl<$Res>
    implements _$TripListResponseCopyWith<$Res> {
  __$TripListResponseCopyWithImpl(this._self, this._then);

  final _TripListResponse _self;
  final $Res Function(_TripListResponse) _then;

/// Create a copy of TripListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(_TripListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<TripDto>,
  ));
}


}


/// @nodoc
mixin _$JoinRequestResponse {

 bool? get success; String? get message; JoinRequestDto? get data;
/// Create a copy of JoinRequestResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinRequestResponseCopyWith<JoinRequestResponse> get copyWith => _$JoinRequestResponseCopyWithImpl<JoinRequestResponse>(this as JoinRequestResponse, _$identity);

  /// Serializes this JoinRequestResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as JoinRequestResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinRequestResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as JoinRequestResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as JoinRequestResponse;
  return 'JoinRequestResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $JoinRequestResponseCopyWith<$Res>  {
  factory $JoinRequestResponseCopyWith(JoinRequestResponse value, $Res Function(JoinRequestResponse) _then) = _$JoinRequestResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, JoinRequestDto? data
});


$JoinRequestDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$JoinRequestResponseCopyWithImpl<$Res>
    implements $JoinRequestResponseCopyWith<$Res> {
  _$JoinRequestResponseCopyWithImpl(this._self, this._then);

  final JoinRequestResponse _self;
  final $Res Function(JoinRequestResponse) _then;

/// Create a copy of JoinRequestResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(JoinRequestResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as JoinRequestDto?,
  ));
}
/// Create a copy of JoinRequestResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JoinRequestDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $JoinRequestDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [JoinRequestResponse].
extension JoinRequestResponsePatterns on JoinRequestResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JoinRequestResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JoinRequestResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JoinRequestResponse value)  $default,){
final _that = this;
switch (_that) {
case _JoinRequestResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JoinRequestResponse value)?  $default,){
final _that = this;
switch (_that) {
case _JoinRequestResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  JoinRequestDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JoinRequestResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  JoinRequestDto? data)  $default,) {final _that = this;
switch (_that) {
case _JoinRequestResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  JoinRequestDto? data)?  $default,) {final _that = this;
switch (_that) {
case _JoinRequestResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JoinRequestResponse implements JoinRequestResponse {
  const _JoinRequestResponse({this.success, this.message, this.data});
  factory _JoinRequestResponse.fromJson(Map<String, dynamic> json) => _$JoinRequestResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  JoinRequestDto? data;

/// Create a copy of JoinRequestResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinRequestResponseCopyWith<_JoinRequestResponse> get copyWith => __$JoinRequestResponseCopyWithImpl<_JoinRequestResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JoinRequestResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinRequestResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'JoinRequestResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$JoinRequestResponseCopyWith<$Res> implements $JoinRequestResponseCopyWith<$Res> {
  factory _$JoinRequestResponseCopyWith(_JoinRequestResponse value, $Res Function(_JoinRequestResponse) _then) = __$JoinRequestResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, JoinRequestDto? data
});


@override $JoinRequestDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$JoinRequestResponseCopyWithImpl<$Res>
    implements _$JoinRequestResponseCopyWith<$Res> {
  __$JoinRequestResponseCopyWithImpl(this._self, this._then);

  final _JoinRequestResponse _self;
  final $Res Function(_JoinRequestResponse) _then;

/// Create a copy of JoinRequestResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_JoinRequestResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as JoinRequestDto?,
  ));
}

/// Create a copy of JoinRequestResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JoinRequestDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $JoinRequestDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$JoinRequestListResponse {

 bool? get success; String? get message; List<JoinRequestDto> get data;
/// Create a copy of JoinRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinRequestListResponseCopyWith<JoinRequestListResponse> get copyWith => _$JoinRequestListResponseCopyWithImpl<JoinRequestListResponse>(this as JoinRequestListResponse, _$identity);

  /// Serializes this JoinRequestListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as JoinRequestListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinRequestListResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as JoinRequestListResponse;
  return Object.hash(runtimeType,_this.success,_this.message,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as JoinRequestListResponse;
  return 'JoinRequestListResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $JoinRequestListResponseCopyWith<$Res>  {
  factory $JoinRequestListResponseCopyWith(JoinRequestListResponse value, $Res Function(JoinRequestListResponse) _then) = _$JoinRequestListResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, List<JoinRequestDto> data
});




}
/// @nodoc
class _$JoinRequestListResponseCopyWithImpl<$Res>
    implements $JoinRequestListResponseCopyWith<$Res> {
  _$JoinRequestListResponseCopyWithImpl(this._self, this._then);

  final JoinRequestListResponse _self;
  final $Res Function(JoinRequestListResponse) _then;

/// Create a copy of JoinRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(JoinRequestListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<JoinRequestDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [JoinRequestListResponse].
extension JoinRequestListResponsePatterns on JoinRequestListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JoinRequestListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JoinRequestListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JoinRequestListResponse value)  $default,){
final _that = this;
switch (_that) {
case _JoinRequestListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JoinRequestListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _JoinRequestListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<JoinRequestDto> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JoinRequestListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<JoinRequestDto> data)  $default,) {final _that = this;
switch (_that) {
case _JoinRequestListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  List<JoinRequestDto> data)?  $default,) {final _that = this;
switch (_that) {
case _JoinRequestListResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JoinRequestListResponse implements JoinRequestListResponse {
  const _JoinRequestListResponse({this.success, this.message,  List<JoinRequestDto> data = const []}): _data = data;
  factory _JoinRequestListResponse.fromJson(Map<String, dynamic> json) => _$JoinRequestListResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
 final  List<JoinRequestDto> _data;
@override@JsonKey() List<JoinRequestDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of JoinRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinRequestListResponseCopyWith<_JoinRequestListResponse> get copyWith => __$JoinRequestListResponseCopyWithImpl<_JoinRequestListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JoinRequestListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinRequestListResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'JoinRequestListResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$JoinRequestListResponseCopyWith<$Res> implements $JoinRequestListResponseCopyWith<$Res> {
  factory _$JoinRequestListResponseCopyWith(_JoinRequestListResponse value, $Res Function(_JoinRequestListResponse) _then) = __$JoinRequestListResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, List<JoinRequestDto> data
});




}
/// @nodoc
class __$JoinRequestListResponseCopyWithImpl<$Res>
    implements _$JoinRequestListResponseCopyWith<$Res> {
  __$JoinRequestListResponseCopyWithImpl(this._self, this._then);

  final _JoinRequestListResponse _self;
  final $Res Function(_JoinRequestListResponse) _then;

/// Create a copy of JoinRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(_JoinRequestListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<JoinRequestDto>,
  ));
}


}


/// @nodoc
mixin _$MemberListResponse {

 bool? get success; String? get message; List<TripMemberDto> get data;
/// Create a copy of MemberListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberListResponseCopyWith<MemberListResponse> get copyWith => _$MemberListResponseCopyWithImpl<MemberListResponse>(this as MemberListResponse, _$identity);

  /// Serializes this MemberListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MemberListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberListResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MemberListResponse;
  return Object.hash(runtimeType,_this.success,_this.message,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as MemberListResponse;
  return 'MemberListResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $MemberListResponseCopyWith<$Res>  {
  factory $MemberListResponseCopyWith(MemberListResponse value, $Res Function(MemberListResponse) _then) = _$MemberListResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, List<TripMemberDto> data
});




}
/// @nodoc
class _$MemberListResponseCopyWithImpl<$Res>
    implements $MemberListResponseCopyWith<$Res> {
  _$MemberListResponseCopyWithImpl(this._self, this._then);

  final MemberListResponse _self;
  final $Res Function(MemberListResponse) _then;

/// Create a copy of MemberListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(MemberListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<TripMemberDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberListResponse].
extension MemberListResponsePatterns on MemberListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberListResponse value)  $default,){
final _that = this;
switch (_that) {
case _MemberListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MemberListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<TripMemberDto> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<TripMemberDto> data)  $default,) {final _that = this;
switch (_that) {
case _MemberListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  List<TripMemberDto> data)?  $default,) {final _that = this;
switch (_that) {
case _MemberListResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberListResponse implements MemberListResponse {
  const _MemberListResponse({this.success, this.message,  List<TripMemberDto> data = const []}): _data = data;
  factory _MemberListResponse.fromJson(Map<String, dynamic> json) => _$MemberListResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
 final  List<TripMemberDto> _data;
@override@JsonKey() List<TripMemberDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of MemberListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberListResponseCopyWith<_MemberListResponse> get copyWith => __$MemberListResponseCopyWithImpl<_MemberListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberListResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'MemberListResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$MemberListResponseCopyWith<$Res> implements $MemberListResponseCopyWith<$Res> {
  factory _$MemberListResponseCopyWith(_MemberListResponse value, $Res Function(_MemberListResponse) _then) = __$MemberListResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, List<TripMemberDto> data
});




}
/// @nodoc
class __$MemberListResponseCopyWithImpl<$Res>
    implements _$MemberListResponseCopyWith<$Res> {
  __$MemberListResponseCopyWithImpl(this._self, this._then);

  final _MemberListResponse _self;
  final $Res Function(_MemberListResponse) _then;

/// Create a copy of MemberListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(_MemberListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<TripMemberDto>,
  ));
}


}


/// @nodoc
mixin _$AcceptJoinData {

 JoinRequestDto get request; TripMemberDto get member; AcceptJoinTripSummary get trip;
/// Create a copy of AcceptJoinData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AcceptJoinDataCopyWith<AcceptJoinData> get copyWith => _$AcceptJoinDataCopyWithImpl<AcceptJoinData>(this as AcceptJoinData, _$identity);

  /// Serializes this AcceptJoinData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AcceptJoinData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AcceptJoinData&&(identical(other.request, _this.request) || other.request == _this.request)&&(identical(other.member, _this.member) || other.member == _this.member)&&(identical(other.trip, _this.trip) || other.trip == _this.trip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AcceptJoinData;
  return Object.hash(runtimeType,_this.request,_this.member,_this.trip);
}

@override
String toString() {
  final _this = this as AcceptJoinData;
  return 'AcceptJoinData(request: ${_this.request}, member: ${_this.member}, trip: ${_this.trip})';
}


}

/// @nodoc
abstract mixin class $AcceptJoinDataCopyWith<$Res>  {
  factory $AcceptJoinDataCopyWith(AcceptJoinData value, $Res Function(AcceptJoinData) _then) = _$AcceptJoinDataCopyWithImpl;
@useResult
$Res call({
 JoinRequestDto request, TripMemberDto member, AcceptJoinTripSummary trip
});


$JoinRequestDtoCopyWith<$Res> get request;$TripMemberDtoCopyWith<$Res> get member;$AcceptJoinTripSummaryCopyWith<$Res> get trip;

}
/// @nodoc
class _$AcceptJoinDataCopyWithImpl<$Res>
    implements $AcceptJoinDataCopyWith<$Res> {
  _$AcceptJoinDataCopyWithImpl(this._self, this._then);

  final AcceptJoinData _self;
  final $Res Function(AcceptJoinData) _then;

/// Create a copy of AcceptJoinData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? request = null,Object? member = null,Object? trip = null,}) {
  return _then(AcceptJoinData(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as JoinRequestDto,member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as TripMemberDto,trip: null == trip ? _self.trip : trip // ignore: cast_nullable_to_non_nullable
as AcceptJoinTripSummary,
  ));
}
/// Create a copy of AcceptJoinData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JoinRequestDtoCopyWith<$Res> get request {
  
  return $JoinRequestDtoCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}/// Create a copy of AcceptJoinData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripMemberDtoCopyWith<$Res> get member {
  
  return $TripMemberDtoCopyWith<$Res>(_self.member, (value) {
    return _then(_self.copyWith(member: value));
  });
}/// Create a copy of AcceptJoinData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AcceptJoinTripSummaryCopyWith<$Res> get trip {
  
  return $AcceptJoinTripSummaryCopyWith<$Res>(_self.trip, (value) {
    return _then(_self.copyWith(trip: value));
  });
}
}


/// Adds pattern-matching-related methods to [AcceptJoinData].
extension AcceptJoinDataPatterns on AcceptJoinData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AcceptJoinData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AcceptJoinData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AcceptJoinData value)  $default,){
final _that = this;
switch (_that) {
case _AcceptJoinData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AcceptJoinData value)?  $default,){
final _that = this;
switch (_that) {
case _AcceptJoinData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( JoinRequestDto request,  TripMemberDto member,  AcceptJoinTripSummary trip)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AcceptJoinData() when $default != null:
return $default(_that.request,_that.member,_that.trip);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( JoinRequestDto request,  TripMemberDto member,  AcceptJoinTripSummary trip)  $default,) {final _that = this;
switch (_that) {
case _AcceptJoinData():
return $default(_that.request,_that.member,_that.trip);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( JoinRequestDto request,  TripMemberDto member,  AcceptJoinTripSummary trip)?  $default,) {final _that = this;
switch (_that) {
case _AcceptJoinData() when $default != null:
return $default(_that.request,_that.member,_that.trip);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AcceptJoinData implements AcceptJoinData {
  const _AcceptJoinData({required this.request, required this.member, required this.trip});
  factory _AcceptJoinData.fromJson(Map<String, dynamic> json) => _$AcceptJoinDataFromJson(json);

@override final  JoinRequestDto request;
@override final  TripMemberDto member;
@override final  AcceptJoinTripSummary trip;

/// Create a copy of AcceptJoinData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AcceptJoinDataCopyWith<_AcceptJoinData> get copyWith => __$AcceptJoinDataCopyWithImpl<_AcceptJoinData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AcceptJoinDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AcceptJoinData&&(identical(other.request, request) || other.request == request)&&(identical(other.member, member) || other.member == member)&&(identical(other.trip, trip) || other.trip == trip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,request,member,trip);
}

@override
String toString() {
    return 'AcceptJoinData(request: $request, member: $member, trip: $trip)';
}


}

/// @nodoc
abstract mixin class _$AcceptJoinDataCopyWith<$Res> implements $AcceptJoinDataCopyWith<$Res> {
  factory _$AcceptJoinDataCopyWith(_AcceptJoinData value, $Res Function(_AcceptJoinData) _then) = __$AcceptJoinDataCopyWithImpl;
@override @useResult
$Res call({
 JoinRequestDto request, TripMemberDto member, AcceptJoinTripSummary trip
});


@override $JoinRequestDtoCopyWith<$Res> get request;@override $TripMemberDtoCopyWith<$Res> get member;@override $AcceptJoinTripSummaryCopyWith<$Res> get trip;

}
/// @nodoc
class __$AcceptJoinDataCopyWithImpl<$Res>
    implements _$AcceptJoinDataCopyWith<$Res> {
  __$AcceptJoinDataCopyWithImpl(this._self, this._then);

  final _AcceptJoinData _self;
  final $Res Function(_AcceptJoinData) _then;

/// Create a copy of AcceptJoinData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? request = null,Object? member = null,Object? trip = null,}) {
  return _then(_AcceptJoinData(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as JoinRequestDto,member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as TripMemberDto,trip: null == trip ? _self.trip : trip // ignore: cast_nullable_to_non_nullable
as AcceptJoinTripSummary,
  ));
}

/// Create a copy of AcceptJoinData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JoinRequestDtoCopyWith<$Res> get request {
  
  return $JoinRequestDtoCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}/// Create a copy of AcceptJoinData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripMemberDtoCopyWith<$Res> get member {
  
  return $TripMemberDtoCopyWith<$Res>(_self.member, (value) {
    return _then(_self.copyWith(member: value));
  });
}/// Create a copy of AcceptJoinData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AcceptJoinTripSummaryCopyWith<$Res> get trip {
  
  return $AcceptJoinTripSummaryCopyWith<$Res>(_self.trip, (value) {
    return _then(_self.copyWith(trip: value));
  });
}
}


/// @nodoc
mixin _$AcceptJoinTripSummary {

 int get id; int get memberCount; int get seatsLeft; int get capacity; String get status;
/// Create a copy of AcceptJoinTripSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AcceptJoinTripSummaryCopyWith<AcceptJoinTripSummary> get copyWith => _$AcceptJoinTripSummaryCopyWithImpl<AcceptJoinTripSummary>(this as AcceptJoinTripSummary, _$identity);

  /// Serializes this AcceptJoinTripSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AcceptJoinTripSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AcceptJoinTripSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount)&&(identical(other.seatsLeft, _this.seatsLeft) || other.seatsLeft == _this.seatsLeft)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AcceptJoinTripSummary;
  return Object.hash(runtimeType,_this.id,_this.memberCount,_this.seatsLeft,_this.capacity,_this.status);
}

@override
String toString() {
  final _this = this as AcceptJoinTripSummary;
  return 'AcceptJoinTripSummary(id: ${_this.id}, memberCount: ${_this.memberCount}, seatsLeft: ${_this.seatsLeft}, capacity: ${_this.capacity}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $AcceptJoinTripSummaryCopyWith<$Res>  {
  factory $AcceptJoinTripSummaryCopyWith(AcceptJoinTripSummary value, $Res Function(AcceptJoinTripSummary) _then) = _$AcceptJoinTripSummaryCopyWithImpl;
@useResult
$Res call({
 int id, int memberCount, int seatsLeft, int capacity, String status
});




}
/// @nodoc
class _$AcceptJoinTripSummaryCopyWithImpl<$Res>
    implements $AcceptJoinTripSummaryCopyWith<$Res> {
  _$AcceptJoinTripSummaryCopyWithImpl(this._self, this._then);

  final AcceptJoinTripSummary _self;
  final $Res Function(AcceptJoinTripSummary) _then;

/// Create a copy of AcceptJoinTripSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? memberCount = null,Object? seatsLeft = null,Object? capacity = null,Object? status = null,}) {
  return _then(AcceptJoinTripSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,seatsLeft: null == seatsLeft ? _self.seatsLeft : seatsLeft // ignore: cast_nullable_to_non_nullable
as int,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AcceptJoinTripSummary].
extension AcceptJoinTripSummaryPatterns on AcceptJoinTripSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AcceptJoinTripSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AcceptJoinTripSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AcceptJoinTripSummary value)  $default,){
final _that = this;
switch (_that) {
case _AcceptJoinTripSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AcceptJoinTripSummary value)?  $default,){
final _that = this;
switch (_that) {
case _AcceptJoinTripSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int memberCount,  int seatsLeft,  int capacity,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AcceptJoinTripSummary() when $default != null:
return $default(_that.id,_that.memberCount,_that.seatsLeft,_that.capacity,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int memberCount,  int seatsLeft,  int capacity,  String status)  $default,) {final _that = this;
switch (_that) {
case _AcceptJoinTripSummary():
return $default(_that.id,_that.memberCount,_that.seatsLeft,_that.capacity,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int memberCount,  int seatsLeft,  int capacity,  String status)?  $default,) {final _that = this;
switch (_that) {
case _AcceptJoinTripSummary() when $default != null:
return $default(_that.id,_that.memberCount,_that.seatsLeft,_that.capacity,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AcceptJoinTripSummary implements AcceptJoinTripSummary {
  const _AcceptJoinTripSummary({required this.id, required this.memberCount, required this.seatsLeft, required this.capacity, required this.status});
  factory _AcceptJoinTripSummary.fromJson(Map<String, dynamic> json) => _$AcceptJoinTripSummaryFromJson(json);

@override final  int id;
@override final  int memberCount;
@override final  int seatsLeft;
@override final  int capacity;
@override final  String status;

/// Create a copy of AcceptJoinTripSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AcceptJoinTripSummaryCopyWith<_AcceptJoinTripSummary> get copyWith => __$AcceptJoinTripSummaryCopyWithImpl<_AcceptJoinTripSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AcceptJoinTripSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AcceptJoinTripSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.seatsLeft, seatsLeft) || other.seatsLeft == seatsLeft)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,memberCount,seatsLeft,capacity,status);
}

@override
String toString() {
    return 'AcceptJoinTripSummary(id: $id, memberCount: $memberCount, seatsLeft: $seatsLeft, capacity: $capacity, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AcceptJoinTripSummaryCopyWith<$Res> implements $AcceptJoinTripSummaryCopyWith<$Res> {
  factory _$AcceptJoinTripSummaryCopyWith(_AcceptJoinTripSummary value, $Res Function(_AcceptJoinTripSummary) _then) = __$AcceptJoinTripSummaryCopyWithImpl;
@override @useResult
$Res call({
 int id, int memberCount, int seatsLeft, int capacity, String status
});




}
/// @nodoc
class __$AcceptJoinTripSummaryCopyWithImpl<$Res>
    implements _$AcceptJoinTripSummaryCopyWith<$Res> {
  __$AcceptJoinTripSummaryCopyWithImpl(this._self, this._then);

  final _AcceptJoinTripSummary _self;
  final $Res Function(_AcceptJoinTripSummary) _then;

/// Create a copy of AcceptJoinTripSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? memberCount = null,Object? seatsLeft = null,Object? capacity = null,Object? status = null,}) {
  return _then(_AcceptJoinTripSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,seatsLeft: null == seatsLeft ? _self.seatsLeft : seatsLeft // ignore: cast_nullable_to_non_nullable
as int,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AcceptJoinResponse {

 bool? get success; String? get message; AcceptJoinData? get data;
/// Create a copy of AcceptJoinResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AcceptJoinResponseCopyWith<AcceptJoinResponse> get copyWith => _$AcceptJoinResponseCopyWithImpl<AcceptJoinResponse>(this as AcceptJoinResponse, _$identity);

  /// Serializes this AcceptJoinResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AcceptJoinResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AcceptJoinResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AcceptJoinResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as AcceptJoinResponse;
  return 'AcceptJoinResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $AcceptJoinResponseCopyWith<$Res>  {
  factory $AcceptJoinResponseCopyWith(AcceptJoinResponse value, $Res Function(AcceptJoinResponse) _then) = _$AcceptJoinResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, AcceptJoinData? data
});


$AcceptJoinDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$AcceptJoinResponseCopyWithImpl<$Res>
    implements $AcceptJoinResponseCopyWith<$Res> {
  _$AcceptJoinResponseCopyWithImpl(this._self, this._then);

  final AcceptJoinResponse _self;
  final $Res Function(AcceptJoinResponse) _then;

/// Create a copy of AcceptJoinResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(AcceptJoinResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as AcceptJoinData?,
  ));
}
/// Create a copy of AcceptJoinResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AcceptJoinDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $AcceptJoinDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [AcceptJoinResponse].
extension AcceptJoinResponsePatterns on AcceptJoinResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AcceptJoinResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AcceptJoinResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AcceptJoinResponse value)  $default,){
final _that = this;
switch (_that) {
case _AcceptJoinResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AcceptJoinResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AcceptJoinResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  AcceptJoinData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AcceptJoinResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  AcceptJoinData? data)  $default,) {final _that = this;
switch (_that) {
case _AcceptJoinResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  AcceptJoinData? data)?  $default,) {final _that = this;
switch (_that) {
case _AcceptJoinResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AcceptJoinResponse implements AcceptJoinResponse {
  const _AcceptJoinResponse({this.success, this.message, this.data});
  factory _AcceptJoinResponse.fromJson(Map<String, dynamic> json) => _$AcceptJoinResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  AcceptJoinData? data;

/// Create a copy of AcceptJoinResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AcceptJoinResponseCopyWith<_AcceptJoinResponse> get copyWith => __$AcceptJoinResponseCopyWithImpl<_AcceptJoinResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AcceptJoinResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AcceptJoinResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'AcceptJoinResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$AcceptJoinResponseCopyWith<$Res> implements $AcceptJoinResponseCopyWith<$Res> {
  factory _$AcceptJoinResponseCopyWith(_AcceptJoinResponse value, $Res Function(_AcceptJoinResponse) _then) = __$AcceptJoinResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, AcceptJoinData? data
});


@override $AcceptJoinDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$AcceptJoinResponseCopyWithImpl<$Res>
    implements _$AcceptJoinResponseCopyWith<$Res> {
  __$AcceptJoinResponseCopyWithImpl(this._self, this._then);

  final _AcceptJoinResponse _self;
  final $Res Function(_AcceptJoinResponse) _then;

/// Create a copy of AcceptJoinResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_AcceptJoinResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as AcceptJoinData?,
  ));
}

/// Create a copy of AcceptJoinResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AcceptJoinDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $AcceptJoinDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
