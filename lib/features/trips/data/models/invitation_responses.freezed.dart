// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invitation_responses.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateInvitationRequest {

 int get userId;
/// Create a copy of CreateInvitationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateInvitationRequestCopyWith<CreateInvitationRequest> get copyWith => _$CreateInvitationRequestCopyWithImpl<CreateInvitationRequest>(this as CreateInvitationRequest, _$identity);

  /// Serializes this CreateInvitationRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateInvitationRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateInvitationRequest&&(identical(other.userId, _this.userId) || other.userId == _this.userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateInvitationRequest;
  return Object.hash(runtimeType,_this.userId);
}

@override
String toString() {
  final _this = this as CreateInvitationRequest;
  return 'CreateInvitationRequest(userId: ${_this.userId})';
}


}

/// @nodoc
abstract mixin class $CreateInvitationRequestCopyWith<$Res>  {
  factory $CreateInvitationRequestCopyWith(CreateInvitationRequest value, $Res Function(CreateInvitationRequest) _then) = _$CreateInvitationRequestCopyWithImpl;
@useResult
$Res call({
 int userId
});




}
/// @nodoc
class _$CreateInvitationRequestCopyWithImpl<$Res>
    implements $CreateInvitationRequestCopyWith<$Res> {
  _$CreateInvitationRequestCopyWithImpl(this._self, this._then);

  final CreateInvitationRequest _self;
  final $Res Function(CreateInvitationRequest) _then;

/// Create a copy of CreateInvitationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,}) {
  return _then(CreateInvitationRequest(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateInvitationRequest].
extension CreateInvitationRequestPatterns on CreateInvitationRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateInvitationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateInvitationRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateInvitationRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateInvitationRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateInvitationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateInvitationRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateInvitationRequest() when $default != null:
return $default(_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userId)  $default,) {final _that = this;
switch (_that) {
case _CreateInvitationRequest():
return $default(_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userId)?  $default,) {final _that = this;
switch (_that) {
case _CreateInvitationRequest() when $default != null:
return $default(_that.userId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateInvitationRequest implements CreateInvitationRequest {
  const _CreateInvitationRequest({required this.userId});
  factory _CreateInvitationRequest.fromJson(Map<String, dynamic> json) => _$CreateInvitationRequestFromJson(json);

@override final  int userId;

/// Create a copy of CreateInvitationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateInvitationRequestCopyWith<_CreateInvitationRequest> get copyWith => __$CreateInvitationRequestCopyWithImpl<_CreateInvitationRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateInvitationRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateInvitationRequest&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId);
}

@override
String toString() {
    return 'CreateInvitationRequest(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$CreateInvitationRequestCopyWith<$Res> implements $CreateInvitationRequestCopyWith<$Res> {
  factory _$CreateInvitationRequestCopyWith(_CreateInvitationRequest value, $Res Function(_CreateInvitationRequest) _then) = __$CreateInvitationRequestCopyWithImpl;
@override @useResult
$Res call({
 int userId
});




}
/// @nodoc
class __$CreateInvitationRequestCopyWithImpl<$Res>
    implements _$CreateInvitationRequestCopyWith<$Res> {
  __$CreateInvitationRequestCopyWithImpl(this._self, this._then);

  final _CreateInvitationRequest _self;
  final $Res Function(_CreateInvitationRequest) _then;

/// Create a copy of CreateInvitationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_CreateInvitationRequest(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$InvitationResponse {

 bool? get success; String? get message; TripInvitationDto? get data;
/// Create a copy of InvitationResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvitationResponseCopyWith<InvitationResponse> get copyWith => _$InvitationResponseCopyWithImpl<InvitationResponse>(this as InvitationResponse, _$identity);

  /// Serializes this InvitationResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InvitationResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvitationResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InvitationResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as InvitationResponse;
  return 'InvitationResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $InvitationResponseCopyWith<$Res>  {
  factory $InvitationResponseCopyWith(InvitationResponse value, $Res Function(InvitationResponse) _then) = _$InvitationResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, TripInvitationDto? data
});


$TripInvitationDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$InvitationResponseCopyWithImpl<$Res>
    implements $InvitationResponseCopyWith<$Res> {
  _$InvitationResponseCopyWithImpl(this._self, this._then);

  final InvitationResponse _self;
  final $Res Function(InvitationResponse) _then;

/// Create a copy of InvitationResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(InvitationResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as TripInvitationDto?,
  ));
}
/// Create a copy of InvitationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripInvitationDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $TripInvitationDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [InvitationResponse].
extension InvitationResponsePatterns on InvitationResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvitationResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvitationResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvitationResponse value)  $default,){
final _that = this;
switch (_that) {
case _InvitationResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvitationResponse value)?  $default,){
final _that = this;
switch (_that) {
case _InvitationResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  TripInvitationDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvitationResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  TripInvitationDto? data)  $default,) {final _that = this;
switch (_that) {
case _InvitationResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  TripInvitationDto? data)?  $default,) {final _that = this;
switch (_that) {
case _InvitationResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvitationResponse implements InvitationResponse {
  const _InvitationResponse({this.success, this.message, this.data});
  factory _InvitationResponse.fromJson(Map<String, dynamic> json) => _$InvitationResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  TripInvitationDto? data;

/// Create a copy of InvitationResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvitationResponseCopyWith<_InvitationResponse> get copyWith => __$InvitationResponseCopyWithImpl<_InvitationResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvitationResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvitationResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'InvitationResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$InvitationResponseCopyWith<$Res> implements $InvitationResponseCopyWith<$Res> {
  factory _$InvitationResponseCopyWith(_InvitationResponse value, $Res Function(_InvitationResponse) _then) = __$InvitationResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, TripInvitationDto? data
});


@override $TripInvitationDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$InvitationResponseCopyWithImpl<$Res>
    implements _$InvitationResponseCopyWith<$Res> {
  __$InvitationResponseCopyWithImpl(this._self, this._then);

  final _InvitationResponse _self;
  final $Res Function(_InvitationResponse) _then;

/// Create a copy of InvitationResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_InvitationResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as TripInvitationDto?,
  ));
}

/// Create a copy of InvitationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripInvitationDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $TripInvitationDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$InvitationListResponse {

 bool? get success; String? get message; List<TripInvitationDto> get data;
/// Create a copy of InvitationListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvitationListResponseCopyWith<InvitationListResponse> get copyWith => _$InvitationListResponseCopyWithImpl<InvitationListResponse>(this as InvitationListResponse, _$identity);

  /// Serializes this InvitationListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InvitationListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvitationListResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InvitationListResponse;
  return Object.hash(runtimeType,_this.success,_this.message,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as InvitationListResponse;
  return 'InvitationListResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $InvitationListResponseCopyWith<$Res>  {
  factory $InvitationListResponseCopyWith(InvitationListResponse value, $Res Function(InvitationListResponse) _then) = _$InvitationListResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, List<TripInvitationDto> data
});




}
/// @nodoc
class _$InvitationListResponseCopyWithImpl<$Res>
    implements $InvitationListResponseCopyWith<$Res> {
  _$InvitationListResponseCopyWithImpl(this._self, this._then);

  final InvitationListResponse _self;
  final $Res Function(InvitationListResponse) _then;

/// Create a copy of InvitationListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(InvitationListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<TripInvitationDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [InvitationListResponse].
extension InvitationListResponsePatterns on InvitationListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvitationListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvitationListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvitationListResponse value)  $default,){
final _that = this;
switch (_that) {
case _InvitationListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvitationListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _InvitationListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<TripInvitationDto> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvitationListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<TripInvitationDto> data)  $default,) {final _that = this;
switch (_that) {
case _InvitationListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  List<TripInvitationDto> data)?  $default,) {final _that = this;
switch (_that) {
case _InvitationListResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvitationListResponse implements InvitationListResponse {
  const _InvitationListResponse({this.success, this.message,  List<TripInvitationDto> data = const []}): _data = data;
  factory _InvitationListResponse.fromJson(Map<String, dynamic> json) => _$InvitationListResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
 final  List<TripInvitationDto> _data;
@override@JsonKey() List<TripInvitationDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of InvitationListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvitationListResponseCopyWith<_InvitationListResponse> get copyWith => __$InvitationListResponseCopyWithImpl<_InvitationListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvitationListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvitationListResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'InvitationListResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$InvitationListResponseCopyWith<$Res> implements $InvitationListResponseCopyWith<$Res> {
  factory _$InvitationListResponseCopyWith(_InvitationListResponse value, $Res Function(_InvitationListResponse) _then) = __$InvitationListResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, List<TripInvitationDto> data
});




}
/// @nodoc
class __$InvitationListResponseCopyWithImpl<$Res>
    implements _$InvitationListResponseCopyWith<$Res> {
  __$InvitationListResponseCopyWithImpl(this._self, this._then);

  final _InvitationListResponse _self;
  final $Res Function(_InvitationListResponse) _then;

/// Create a copy of InvitationListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(_InvitationListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<TripInvitationDto>,
  ));
}


}


/// @nodoc
mixin _$InvitableUserListResponse {

 bool? get success; String? get message; List<InvitableUserDto> get data;
/// Create a copy of InvitableUserListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvitableUserListResponseCopyWith<InvitableUserListResponse> get copyWith => _$InvitableUserListResponseCopyWithImpl<InvitableUserListResponse>(this as InvitableUserListResponse, _$identity);

  /// Serializes this InvitableUserListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InvitableUserListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvitableUserListResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InvitableUserListResponse;
  return Object.hash(runtimeType,_this.success,_this.message,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as InvitableUserListResponse;
  return 'InvitableUserListResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $InvitableUserListResponseCopyWith<$Res>  {
  factory $InvitableUserListResponseCopyWith(InvitableUserListResponse value, $Res Function(InvitableUserListResponse) _then) = _$InvitableUserListResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, List<InvitableUserDto> data
});




}
/// @nodoc
class _$InvitableUserListResponseCopyWithImpl<$Res>
    implements $InvitableUserListResponseCopyWith<$Res> {
  _$InvitableUserListResponseCopyWithImpl(this._self, this._then);

  final InvitableUserListResponse _self;
  final $Res Function(InvitableUserListResponse) _then;

/// Create a copy of InvitableUserListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(InvitableUserListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<InvitableUserDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [InvitableUserListResponse].
extension InvitableUserListResponsePatterns on InvitableUserListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvitableUserListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvitableUserListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvitableUserListResponse value)  $default,){
final _that = this;
switch (_that) {
case _InvitableUserListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvitableUserListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _InvitableUserListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<InvitableUserDto> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvitableUserListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<InvitableUserDto> data)  $default,) {final _that = this;
switch (_that) {
case _InvitableUserListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  List<InvitableUserDto> data)?  $default,) {final _that = this;
switch (_that) {
case _InvitableUserListResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvitableUserListResponse implements InvitableUserListResponse {
  const _InvitableUserListResponse({this.success, this.message,  List<InvitableUserDto> data = const []}): _data = data;
  factory _InvitableUserListResponse.fromJson(Map<String, dynamic> json) => _$InvitableUserListResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
 final  List<InvitableUserDto> _data;
@override@JsonKey() List<InvitableUserDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of InvitableUserListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvitableUserListResponseCopyWith<_InvitableUserListResponse> get copyWith => __$InvitableUserListResponseCopyWithImpl<_InvitableUserListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvitableUserListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvitableUserListResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'InvitableUserListResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$InvitableUserListResponseCopyWith<$Res> implements $InvitableUserListResponseCopyWith<$Res> {
  factory _$InvitableUserListResponseCopyWith(_InvitableUserListResponse value, $Res Function(_InvitableUserListResponse) _then) = __$InvitableUserListResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, List<InvitableUserDto> data
});




}
/// @nodoc
class __$InvitableUserListResponseCopyWithImpl<$Res>
    implements _$InvitableUserListResponseCopyWith<$Res> {
  __$InvitableUserListResponseCopyWithImpl(this._self, this._then);

  final _InvitableUserListResponse _self;
  final $Res Function(_InvitableUserListResponse) _then;

/// Create a copy of InvitableUserListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(_InvitableUserListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<InvitableUserDto>,
  ));
}


}


/// @nodoc
mixin _$AcceptInvitationData {

 TripInvitationDto get invitation; AcceptJoinTripSummary get trip;
/// Create a copy of AcceptInvitationData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AcceptInvitationDataCopyWith<AcceptInvitationData> get copyWith => _$AcceptInvitationDataCopyWithImpl<AcceptInvitationData>(this as AcceptInvitationData, _$identity);

  /// Serializes this AcceptInvitationData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AcceptInvitationData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AcceptInvitationData&&(identical(other.invitation, _this.invitation) || other.invitation == _this.invitation)&&(identical(other.trip, _this.trip) || other.trip == _this.trip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AcceptInvitationData;
  return Object.hash(runtimeType,_this.invitation,_this.trip);
}

@override
String toString() {
  final _this = this as AcceptInvitationData;
  return 'AcceptInvitationData(invitation: ${_this.invitation}, trip: ${_this.trip})';
}


}

/// @nodoc
abstract mixin class $AcceptInvitationDataCopyWith<$Res>  {
  factory $AcceptInvitationDataCopyWith(AcceptInvitationData value, $Res Function(AcceptInvitationData) _then) = _$AcceptInvitationDataCopyWithImpl;
@useResult
$Res call({
 TripInvitationDto invitation, AcceptJoinTripSummary trip
});


$TripInvitationDtoCopyWith<$Res> get invitation;$AcceptJoinTripSummaryCopyWith<$Res> get trip;

}
/// @nodoc
class _$AcceptInvitationDataCopyWithImpl<$Res>
    implements $AcceptInvitationDataCopyWith<$Res> {
  _$AcceptInvitationDataCopyWithImpl(this._self, this._then);

  final AcceptInvitationData _self;
  final $Res Function(AcceptInvitationData) _then;

/// Create a copy of AcceptInvitationData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? invitation = null,Object? trip = null,}) {
  return _then(AcceptInvitationData(
invitation: null == invitation ? _self.invitation : invitation // ignore: cast_nullable_to_non_nullable
as TripInvitationDto,trip: null == trip ? _self.trip : trip // ignore: cast_nullable_to_non_nullable
as AcceptJoinTripSummary,
  ));
}
/// Create a copy of AcceptInvitationData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripInvitationDtoCopyWith<$Res> get invitation {
  
  return $TripInvitationDtoCopyWith<$Res>(_self.invitation, (value) {
    return _then(_self.copyWith(invitation: value));
  });
}/// Create a copy of AcceptInvitationData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AcceptJoinTripSummaryCopyWith<$Res> get trip {
  
  return $AcceptJoinTripSummaryCopyWith<$Res>(_self.trip, (value) {
    return _then(_self.copyWith(trip: value));
  });
}
}


/// Adds pattern-matching-related methods to [AcceptInvitationData].
extension AcceptInvitationDataPatterns on AcceptInvitationData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AcceptInvitationData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AcceptInvitationData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AcceptInvitationData value)  $default,){
final _that = this;
switch (_that) {
case _AcceptInvitationData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AcceptInvitationData value)?  $default,){
final _that = this;
switch (_that) {
case _AcceptInvitationData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TripInvitationDto invitation,  AcceptJoinTripSummary trip)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AcceptInvitationData() when $default != null:
return $default(_that.invitation,_that.trip);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TripInvitationDto invitation,  AcceptJoinTripSummary trip)  $default,) {final _that = this;
switch (_that) {
case _AcceptInvitationData():
return $default(_that.invitation,_that.trip);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TripInvitationDto invitation,  AcceptJoinTripSummary trip)?  $default,) {final _that = this;
switch (_that) {
case _AcceptInvitationData() when $default != null:
return $default(_that.invitation,_that.trip);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AcceptInvitationData implements AcceptInvitationData {
  const _AcceptInvitationData({required this.invitation, required this.trip});
  factory _AcceptInvitationData.fromJson(Map<String, dynamic> json) => _$AcceptInvitationDataFromJson(json);

@override final  TripInvitationDto invitation;
@override final  AcceptJoinTripSummary trip;

/// Create a copy of AcceptInvitationData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AcceptInvitationDataCopyWith<_AcceptInvitationData> get copyWith => __$AcceptInvitationDataCopyWithImpl<_AcceptInvitationData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AcceptInvitationDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AcceptInvitationData&&(identical(other.invitation, invitation) || other.invitation == invitation)&&(identical(other.trip, trip) || other.trip == trip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,invitation,trip);
}

@override
String toString() {
    return 'AcceptInvitationData(invitation: $invitation, trip: $trip)';
}


}

/// @nodoc
abstract mixin class _$AcceptInvitationDataCopyWith<$Res> implements $AcceptInvitationDataCopyWith<$Res> {
  factory _$AcceptInvitationDataCopyWith(_AcceptInvitationData value, $Res Function(_AcceptInvitationData) _then) = __$AcceptInvitationDataCopyWithImpl;
@override @useResult
$Res call({
 TripInvitationDto invitation, AcceptJoinTripSummary trip
});


@override $TripInvitationDtoCopyWith<$Res> get invitation;@override $AcceptJoinTripSummaryCopyWith<$Res> get trip;

}
/// @nodoc
class __$AcceptInvitationDataCopyWithImpl<$Res>
    implements _$AcceptInvitationDataCopyWith<$Res> {
  __$AcceptInvitationDataCopyWithImpl(this._self, this._then);

  final _AcceptInvitationData _self;
  final $Res Function(_AcceptInvitationData) _then;

/// Create a copy of AcceptInvitationData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? invitation = null,Object? trip = null,}) {
  return _then(_AcceptInvitationData(
invitation: null == invitation ? _self.invitation : invitation // ignore: cast_nullable_to_non_nullable
as TripInvitationDto,trip: null == trip ? _self.trip : trip // ignore: cast_nullable_to_non_nullable
as AcceptJoinTripSummary,
  ));
}

/// Create a copy of AcceptInvitationData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripInvitationDtoCopyWith<$Res> get invitation {
  
  return $TripInvitationDtoCopyWith<$Res>(_self.invitation, (value) {
    return _then(_self.copyWith(invitation: value));
  });
}/// Create a copy of AcceptInvitationData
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
mixin _$AcceptInvitationResponse {

 bool? get success; String? get message; AcceptInvitationData? get data;
/// Create a copy of AcceptInvitationResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AcceptInvitationResponseCopyWith<AcceptInvitationResponse> get copyWith => _$AcceptInvitationResponseCopyWithImpl<AcceptInvitationResponse>(this as AcceptInvitationResponse, _$identity);

  /// Serializes this AcceptInvitationResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AcceptInvitationResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AcceptInvitationResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AcceptInvitationResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as AcceptInvitationResponse;
  return 'AcceptInvitationResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $AcceptInvitationResponseCopyWith<$Res>  {
  factory $AcceptInvitationResponseCopyWith(AcceptInvitationResponse value, $Res Function(AcceptInvitationResponse) _then) = _$AcceptInvitationResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, AcceptInvitationData? data
});


$AcceptInvitationDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$AcceptInvitationResponseCopyWithImpl<$Res>
    implements $AcceptInvitationResponseCopyWith<$Res> {
  _$AcceptInvitationResponseCopyWithImpl(this._self, this._then);

  final AcceptInvitationResponse _self;
  final $Res Function(AcceptInvitationResponse) _then;

/// Create a copy of AcceptInvitationResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(AcceptInvitationResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as AcceptInvitationData?,
  ));
}
/// Create a copy of AcceptInvitationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AcceptInvitationDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $AcceptInvitationDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [AcceptInvitationResponse].
extension AcceptInvitationResponsePatterns on AcceptInvitationResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AcceptInvitationResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AcceptInvitationResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AcceptInvitationResponse value)  $default,){
final _that = this;
switch (_that) {
case _AcceptInvitationResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AcceptInvitationResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AcceptInvitationResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  AcceptInvitationData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AcceptInvitationResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  AcceptInvitationData? data)  $default,) {final _that = this;
switch (_that) {
case _AcceptInvitationResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  AcceptInvitationData? data)?  $default,) {final _that = this;
switch (_that) {
case _AcceptInvitationResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AcceptInvitationResponse implements AcceptInvitationResponse {
  const _AcceptInvitationResponse({this.success, this.message, this.data});
  factory _AcceptInvitationResponse.fromJson(Map<String, dynamic> json) => _$AcceptInvitationResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  AcceptInvitationData? data;

/// Create a copy of AcceptInvitationResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AcceptInvitationResponseCopyWith<_AcceptInvitationResponse> get copyWith => __$AcceptInvitationResponseCopyWithImpl<_AcceptInvitationResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AcceptInvitationResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AcceptInvitationResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'AcceptInvitationResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$AcceptInvitationResponseCopyWith<$Res> implements $AcceptInvitationResponseCopyWith<$Res> {
  factory _$AcceptInvitationResponseCopyWith(_AcceptInvitationResponse value, $Res Function(_AcceptInvitationResponse) _then) = __$AcceptInvitationResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, AcceptInvitationData? data
});


@override $AcceptInvitationDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$AcceptInvitationResponseCopyWithImpl<$Res>
    implements _$AcceptInvitationResponseCopyWith<$Res> {
  __$AcceptInvitationResponseCopyWithImpl(this._self, this._then);

  final _AcceptInvitationResponse _self;
  final $Res Function(_AcceptInvitationResponse) _then;

/// Create a copy of AcceptInvitationResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_AcceptInvitationResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as AcceptInvitationData?,
  ));
}

/// Create a copy of AcceptInvitationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AcceptInvitationDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $AcceptInvitationDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
