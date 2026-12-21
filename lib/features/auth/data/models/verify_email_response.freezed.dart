// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_email_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VerifyEmailResponse {

 bool? get success; String? get message; VerifyEmailData? get data;
/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifyEmailResponseCopyWith<VerifyEmailResponse> get copyWith => _$VerifyEmailResponseCopyWithImpl<VerifyEmailResponse>(this as VerifyEmailResponse, _$identity);

  /// Serializes this VerifyEmailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VerifyEmailResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifyEmailResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VerifyEmailResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as VerifyEmailResponse;
  return 'VerifyEmailResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $VerifyEmailResponseCopyWith<$Res>  {
  factory $VerifyEmailResponseCopyWith(VerifyEmailResponse value, $Res Function(VerifyEmailResponse) _then) = _$VerifyEmailResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, VerifyEmailData? data
});


$VerifyEmailDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$VerifyEmailResponseCopyWithImpl<$Res>
    implements $VerifyEmailResponseCopyWith<$Res> {
  _$VerifyEmailResponseCopyWithImpl(this._self, this._then);

  final VerifyEmailResponse _self;
  final $Res Function(VerifyEmailResponse) _then;

/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(VerifyEmailResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as VerifyEmailData?,
  ));
}
/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerifyEmailDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $VerifyEmailDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [VerifyEmailResponse].
extension VerifyEmailResponsePatterns on VerifyEmailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerifyEmailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerifyEmailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerifyEmailResponse value)  $default,){
final _that = this;
switch (_that) {
case _VerifyEmailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerifyEmailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _VerifyEmailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  VerifyEmailData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerifyEmailResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  VerifyEmailData? data)  $default,) {final _that = this;
switch (_that) {
case _VerifyEmailResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  VerifyEmailData? data)?  $default,) {final _that = this;
switch (_that) {
case _VerifyEmailResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VerifyEmailResponse implements VerifyEmailResponse {
  const _VerifyEmailResponse({this.success, this.message, this.data});
  factory _VerifyEmailResponse.fromJson(Map<String, dynamic> json) => _$VerifyEmailResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  VerifyEmailData? data;

/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyEmailResponseCopyWith<_VerifyEmailResponse> get copyWith => __$VerifyEmailResponseCopyWithImpl<_VerifyEmailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerifyEmailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyEmailResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'VerifyEmailResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$VerifyEmailResponseCopyWith<$Res> implements $VerifyEmailResponseCopyWith<$Res> {
  factory _$VerifyEmailResponseCopyWith(_VerifyEmailResponse value, $Res Function(_VerifyEmailResponse) _then) = __$VerifyEmailResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, VerifyEmailData? data
});


@override $VerifyEmailDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$VerifyEmailResponseCopyWithImpl<$Res>
    implements _$VerifyEmailResponseCopyWith<$Res> {
  __$VerifyEmailResponseCopyWithImpl(this._self, this._then);

  final _VerifyEmailResponse _self;
  final $Res Function(_VerifyEmailResponse) _then;

/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_VerifyEmailResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as VerifyEmailData?,
  ));
}

/// Create a copy of VerifyEmailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerifyEmailDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $VerifyEmailDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$VerifyEmailData {

 AuthUserDto get user; String get accessToken; String get refreshToken;
/// Create a copy of VerifyEmailData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifyEmailDataCopyWith<VerifyEmailData> get copyWith => _$VerifyEmailDataCopyWithImpl<VerifyEmailData>(this as VerifyEmailData, _$identity);

  /// Serializes this VerifyEmailData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VerifyEmailData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifyEmailData&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.accessToken, _this.accessToken) || other.accessToken == _this.accessToken)&&(identical(other.refreshToken, _this.refreshToken) || other.refreshToken == _this.refreshToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VerifyEmailData;
  return Object.hash(runtimeType,_this.user,_this.accessToken,_this.refreshToken);
}

@override
String toString() {
  final _this = this as VerifyEmailData;
  return 'VerifyEmailData(user: ${_this.user}, accessToken: ${_this.accessToken}, refreshToken: ${_this.refreshToken})';
}


}

/// @nodoc
abstract mixin class $VerifyEmailDataCopyWith<$Res>  {
  factory $VerifyEmailDataCopyWith(VerifyEmailData value, $Res Function(VerifyEmailData) _then) = _$VerifyEmailDataCopyWithImpl;
@useResult
$Res call({
 AuthUserDto user, String accessToken, String refreshToken
});


$AuthUserDtoCopyWith<$Res> get user;

}
/// @nodoc
class _$VerifyEmailDataCopyWithImpl<$Res>
    implements $VerifyEmailDataCopyWith<$Res> {
  _$VerifyEmailDataCopyWithImpl(this._self, this._then);

  final VerifyEmailData _self;
  final $Res Function(VerifyEmailData) _then;

/// Create a copy of VerifyEmailData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? accessToken = null,Object? refreshToken = null,}) {
  return _then(VerifyEmailData(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthUserDto,accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of VerifyEmailData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthUserDtoCopyWith<$Res> get user {
  
  return $AuthUserDtoCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [VerifyEmailData].
extension VerifyEmailDataPatterns on VerifyEmailData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerifyEmailData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerifyEmailData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerifyEmailData value)  $default,){
final _that = this;
switch (_that) {
case _VerifyEmailData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerifyEmailData value)?  $default,){
final _that = this;
switch (_that) {
case _VerifyEmailData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AuthUserDto user,  String accessToken,  String refreshToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerifyEmailData() when $default != null:
return $default(_that.user,_that.accessToken,_that.refreshToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AuthUserDto user,  String accessToken,  String refreshToken)  $default,) {final _that = this;
switch (_that) {
case _VerifyEmailData():
return $default(_that.user,_that.accessToken,_that.refreshToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AuthUserDto user,  String accessToken,  String refreshToken)?  $default,) {final _that = this;
switch (_that) {
case _VerifyEmailData() when $default != null:
return $default(_that.user,_that.accessToken,_that.refreshToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VerifyEmailData implements VerifyEmailData {
  const _VerifyEmailData({required this.user, required this.accessToken, required this.refreshToken});
  factory _VerifyEmailData.fromJson(Map<String, dynamic> json) => _$VerifyEmailDataFromJson(json);

@override final  AuthUserDto user;
@override final  String accessToken;
@override final  String refreshToken;

/// Create a copy of VerifyEmailData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyEmailDataCopyWith<_VerifyEmailData> get copyWith => __$VerifyEmailDataCopyWithImpl<_VerifyEmailData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerifyEmailDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyEmailData&&(identical(other.user, user) || other.user == user)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,user,accessToken,refreshToken);
}

@override
String toString() {
    return 'VerifyEmailData(user: $user, accessToken: $accessToken, refreshToken: $refreshToken)';
}


}

/// @nodoc
abstract mixin class _$VerifyEmailDataCopyWith<$Res> implements $VerifyEmailDataCopyWith<$Res> {
  factory _$VerifyEmailDataCopyWith(_VerifyEmailData value, $Res Function(_VerifyEmailData) _then) = __$VerifyEmailDataCopyWithImpl;
@override @useResult
$Res call({
 AuthUserDto user, String accessToken, String refreshToken
});


@override $AuthUserDtoCopyWith<$Res> get user;

}
/// @nodoc
class __$VerifyEmailDataCopyWithImpl<$Res>
    implements _$VerifyEmailDataCopyWith<$Res> {
  __$VerifyEmailDataCopyWithImpl(this._self, this._then);

  final _VerifyEmailData _self;
  final $Res Function(_VerifyEmailData) _then;

/// Create a copy of VerifyEmailData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? accessToken = null,Object? refreshToken = null,}) {
  return _then(_VerifyEmailData(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthUserDto,accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of VerifyEmailData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthUserDtoCopyWith<$Res> get user {
  
  return $AuthUserDtoCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
