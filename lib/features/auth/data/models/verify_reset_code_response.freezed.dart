// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_reset_code_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VerifyResetCodeResponse {

 bool? get success; String? get message; VerifyResetCodeData? get data;
/// Create a copy of VerifyResetCodeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifyResetCodeResponseCopyWith<VerifyResetCodeResponse> get copyWith => _$VerifyResetCodeResponseCopyWithImpl<VerifyResetCodeResponse>(this as VerifyResetCodeResponse, _$identity);

  /// Serializes this VerifyResetCodeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VerifyResetCodeResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifyResetCodeResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VerifyResetCodeResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as VerifyResetCodeResponse;
  return 'VerifyResetCodeResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $VerifyResetCodeResponseCopyWith<$Res>  {
  factory $VerifyResetCodeResponseCopyWith(VerifyResetCodeResponse value, $Res Function(VerifyResetCodeResponse) _then) = _$VerifyResetCodeResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, VerifyResetCodeData? data
});


$VerifyResetCodeDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$VerifyResetCodeResponseCopyWithImpl<$Res>
    implements $VerifyResetCodeResponseCopyWith<$Res> {
  _$VerifyResetCodeResponseCopyWithImpl(this._self, this._then);

  final VerifyResetCodeResponse _self;
  final $Res Function(VerifyResetCodeResponse) _then;

/// Create a copy of VerifyResetCodeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(VerifyResetCodeResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as VerifyResetCodeData?,
  ));
}
/// Create a copy of VerifyResetCodeResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerifyResetCodeDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $VerifyResetCodeDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [VerifyResetCodeResponse].
extension VerifyResetCodeResponsePatterns on VerifyResetCodeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerifyResetCodeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerifyResetCodeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerifyResetCodeResponse value)  $default,){
final _that = this;
switch (_that) {
case _VerifyResetCodeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerifyResetCodeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _VerifyResetCodeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  VerifyResetCodeData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerifyResetCodeResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  VerifyResetCodeData? data)  $default,) {final _that = this;
switch (_that) {
case _VerifyResetCodeResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  VerifyResetCodeData? data)?  $default,) {final _that = this;
switch (_that) {
case _VerifyResetCodeResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VerifyResetCodeResponse implements VerifyResetCodeResponse {
  const _VerifyResetCodeResponse({this.success, this.message, this.data});
  factory _VerifyResetCodeResponse.fromJson(Map<String, dynamic> json) => _$VerifyResetCodeResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  VerifyResetCodeData? data;

/// Create a copy of VerifyResetCodeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyResetCodeResponseCopyWith<_VerifyResetCodeResponse> get copyWith => __$VerifyResetCodeResponseCopyWithImpl<_VerifyResetCodeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerifyResetCodeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyResetCodeResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'VerifyResetCodeResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$VerifyResetCodeResponseCopyWith<$Res> implements $VerifyResetCodeResponseCopyWith<$Res> {
  factory _$VerifyResetCodeResponseCopyWith(_VerifyResetCodeResponse value, $Res Function(_VerifyResetCodeResponse) _then) = __$VerifyResetCodeResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, VerifyResetCodeData? data
});


@override $VerifyResetCodeDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$VerifyResetCodeResponseCopyWithImpl<$Res>
    implements _$VerifyResetCodeResponseCopyWith<$Res> {
  __$VerifyResetCodeResponseCopyWithImpl(this._self, this._then);

  final _VerifyResetCodeResponse _self;
  final $Res Function(_VerifyResetCodeResponse) _then;

/// Create a copy of VerifyResetCodeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_VerifyResetCodeResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as VerifyResetCodeData?,
  ));
}

/// Create a copy of VerifyResetCodeResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerifyResetCodeDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $VerifyResetCodeDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$VerifyResetCodeData {

 String get resetToken;
/// Create a copy of VerifyResetCodeData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifyResetCodeDataCopyWith<VerifyResetCodeData> get copyWith => _$VerifyResetCodeDataCopyWithImpl<VerifyResetCodeData>(this as VerifyResetCodeData, _$identity);

  /// Serializes this VerifyResetCodeData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VerifyResetCodeData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifyResetCodeData&&(identical(other.resetToken, _this.resetToken) || other.resetToken == _this.resetToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VerifyResetCodeData;
  return Object.hash(runtimeType,_this.resetToken);
}

@override
String toString() {
  final _this = this as VerifyResetCodeData;
  return 'VerifyResetCodeData(resetToken: ${_this.resetToken})';
}


}

/// @nodoc
abstract mixin class $VerifyResetCodeDataCopyWith<$Res>  {
  factory $VerifyResetCodeDataCopyWith(VerifyResetCodeData value, $Res Function(VerifyResetCodeData) _then) = _$VerifyResetCodeDataCopyWithImpl;
@useResult
$Res call({
 String resetToken
});




}
/// @nodoc
class _$VerifyResetCodeDataCopyWithImpl<$Res>
    implements $VerifyResetCodeDataCopyWith<$Res> {
  _$VerifyResetCodeDataCopyWithImpl(this._self, this._then);

  final VerifyResetCodeData _self;
  final $Res Function(VerifyResetCodeData) _then;

/// Create a copy of VerifyResetCodeData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resetToken = null,}) {
  return _then(VerifyResetCodeData(
resetToken: null == resetToken ? _self.resetToken : resetToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VerifyResetCodeData].
extension VerifyResetCodeDataPatterns on VerifyResetCodeData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerifyResetCodeData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerifyResetCodeData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerifyResetCodeData value)  $default,){
final _that = this;
switch (_that) {
case _VerifyResetCodeData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerifyResetCodeData value)?  $default,){
final _that = this;
switch (_that) {
case _VerifyResetCodeData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String resetToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerifyResetCodeData() when $default != null:
return $default(_that.resetToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String resetToken)  $default,) {final _that = this;
switch (_that) {
case _VerifyResetCodeData():
return $default(_that.resetToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String resetToken)?  $default,) {final _that = this;
switch (_that) {
case _VerifyResetCodeData() when $default != null:
return $default(_that.resetToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VerifyResetCodeData implements VerifyResetCodeData {
  const _VerifyResetCodeData({required this.resetToken});
  factory _VerifyResetCodeData.fromJson(Map<String, dynamic> json) => _$VerifyResetCodeDataFromJson(json);

@override final  String resetToken;

/// Create a copy of VerifyResetCodeData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyResetCodeDataCopyWith<_VerifyResetCodeData> get copyWith => __$VerifyResetCodeDataCopyWithImpl<_VerifyResetCodeData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerifyResetCodeDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyResetCodeData&&(identical(other.resetToken, resetToken) || other.resetToken == resetToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,resetToken);
}

@override
String toString() {
    return 'VerifyResetCodeData(resetToken: $resetToken)';
}


}

/// @nodoc
abstract mixin class _$VerifyResetCodeDataCopyWith<$Res> implements $VerifyResetCodeDataCopyWith<$Res> {
  factory _$VerifyResetCodeDataCopyWith(_VerifyResetCodeData value, $Res Function(_VerifyResetCodeData) _then) = __$VerifyResetCodeDataCopyWithImpl;
@override @useResult
$Res call({
 String resetToken
});




}
/// @nodoc
class __$VerifyResetCodeDataCopyWithImpl<$Res>
    implements _$VerifyResetCodeDataCopyWith<$Res> {
  __$VerifyResetCodeDataCopyWithImpl(this._self, this._then);

  final _VerifyResetCodeData _self;
  final $Res Function(_VerifyResetCodeData) _then;

/// Create a copy of VerifyResetCodeData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resetToken = null,}) {
  return _then(_VerifyResetCodeData(
resetToken: null == resetToken ? _self.resetToken : resetToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
