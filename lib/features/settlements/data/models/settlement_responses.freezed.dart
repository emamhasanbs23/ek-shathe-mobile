// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settlement_responses.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettlementSnapshotResponse {

 bool? get success; String? get message; SettlementSnapshotDto? get data;
/// Create a copy of SettlementSnapshotResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettlementSnapshotResponseCopyWith<SettlementSnapshotResponse> get copyWith => _$SettlementSnapshotResponseCopyWithImpl<SettlementSnapshotResponse>(this as SettlementSnapshotResponse, _$identity);

  /// Serializes this SettlementSnapshotResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SettlementSnapshotResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettlementSnapshotResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SettlementSnapshotResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as SettlementSnapshotResponse;
  return 'SettlementSnapshotResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $SettlementSnapshotResponseCopyWith<$Res>  {
  factory $SettlementSnapshotResponseCopyWith(SettlementSnapshotResponse value, $Res Function(SettlementSnapshotResponse) _then) = _$SettlementSnapshotResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, SettlementSnapshotDto? data
});


$SettlementSnapshotDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$SettlementSnapshotResponseCopyWithImpl<$Res>
    implements $SettlementSnapshotResponseCopyWith<$Res> {
  _$SettlementSnapshotResponseCopyWithImpl(this._self, this._then);

  final SettlementSnapshotResponse _self;
  final $Res Function(SettlementSnapshotResponse) _then;

/// Create a copy of SettlementSnapshotResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(SettlementSnapshotResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SettlementSnapshotDto?,
  ));
}
/// Create a copy of SettlementSnapshotResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SettlementSnapshotDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $SettlementSnapshotDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [SettlementSnapshotResponse].
extension SettlementSnapshotResponsePatterns on SettlementSnapshotResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettlementSnapshotResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettlementSnapshotResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettlementSnapshotResponse value)  $default,){
final _that = this;
switch (_that) {
case _SettlementSnapshotResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettlementSnapshotResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SettlementSnapshotResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  SettlementSnapshotDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettlementSnapshotResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  SettlementSnapshotDto? data)  $default,) {final _that = this;
switch (_that) {
case _SettlementSnapshotResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  SettlementSnapshotDto? data)?  $default,) {final _that = this;
switch (_that) {
case _SettlementSnapshotResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettlementSnapshotResponse implements SettlementSnapshotResponse {
  const _SettlementSnapshotResponse({this.success, this.message, this.data});
  factory _SettlementSnapshotResponse.fromJson(Map<String, dynamic> json) => _$SettlementSnapshotResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  SettlementSnapshotDto? data;

/// Create a copy of SettlementSnapshotResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettlementSnapshotResponseCopyWith<_SettlementSnapshotResponse> get copyWith => __$SettlementSnapshotResponseCopyWithImpl<_SettlementSnapshotResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettlementSnapshotResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettlementSnapshotResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'SettlementSnapshotResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$SettlementSnapshotResponseCopyWith<$Res> implements $SettlementSnapshotResponseCopyWith<$Res> {
  factory _$SettlementSnapshotResponseCopyWith(_SettlementSnapshotResponse value, $Res Function(_SettlementSnapshotResponse) _then) = __$SettlementSnapshotResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, SettlementSnapshotDto? data
});


@override $SettlementSnapshotDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$SettlementSnapshotResponseCopyWithImpl<$Res>
    implements _$SettlementSnapshotResponseCopyWith<$Res> {
  __$SettlementSnapshotResponseCopyWithImpl(this._self, this._then);

  final _SettlementSnapshotResponse _self;
  final $Res Function(_SettlementSnapshotResponse) _then;

/// Create a copy of SettlementSnapshotResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_SettlementSnapshotResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SettlementSnapshotDto?,
  ));
}

/// Create a copy of SettlementSnapshotResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SettlementSnapshotDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $SettlementSnapshotDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$SettlementResponse {

 bool? get success; String? get message; SettlementDto? get data;
/// Create a copy of SettlementResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettlementResponseCopyWith<SettlementResponse> get copyWith => _$SettlementResponseCopyWithImpl<SettlementResponse>(this as SettlementResponse, _$identity);

  /// Serializes this SettlementResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SettlementResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettlementResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SettlementResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as SettlementResponse;
  return 'SettlementResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $SettlementResponseCopyWith<$Res>  {
  factory $SettlementResponseCopyWith(SettlementResponse value, $Res Function(SettlementResponse) _then) = _$SettlementResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, SettlementDto? data
});


$SettlementDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$SettlementResponseCopyWithImpl<$Res>
    implements $SettlementResponseCopyWith<$Res> {
  _$SettlementResponseCopyWithImpl(this._self, this._then);

  final SettlementResponse _self;
  final $Res Function(SettlementResponse) _then;

/// Create a copy of SettlementResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(SettlementResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SettlementDto?,
  ));
}
/// Create a copy of SettlementResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SettlementDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $SettlementDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [SettlementResponse].
extension SettlementResponsePatterns on SettlementResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettlementResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettlementResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettlementResponse value)  $default,){
final _that = this;
switch (_that) {
case _SettlementResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettlementResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SettlementResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  SettlementDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettlementResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  SettlementDto? data)  $default,) {final _that = this;
switch (_that) {
case _SettlementResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  SettlementDto? data)?  $default,) {final _that = this;
switch (_that) {
case _SettlementResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettlementResponse implements SettlementResponse {
  const _SettlementResponse({this.success, this.message, this.data});
  factory _SettlementResponse.fromJson(Map<String, dynamic> json) => _$SettlementResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  SettlementDto? data;

/// Create a copy of SettlementResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettlementResponseCopyWith<_SettlementResponse> get copyWith => __$SettlementResponseCopyWithImpl<_SettlementResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettlementResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettlementResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'SettlementResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$SettlementResponseCopyWith<$Res> implements $SettlementResponseCopyWith<$Res> {
  factory _$SettlementResponseCopyWith(_SettlementResponse value, $Res Function(_SettlementResponse) _then) = __$SettlementResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, SettlementDto? data
});


@override $SettlementDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$SettlementResponseCopyWithImpl<$Res>
    implements _$SettlementResponseCopyWith<$Res> {
  __$SettlementResponseCopyWithImpl(this._self, this._then);

  final _SettlementResponse _self;
  final $Res Function(_SettlementResponse) _then;

/// Create a copy of SettlementResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_SettlementResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SettlementDto?,
  ));
}

/// Create a copy of SettlementResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SettlementDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $SettlementDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$ProofUploadUrlResponse {

 bool? get success; String? get message; ProofUploadUrlDto? get data;
/// Create a copy of ProofUploadUrlResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProofUploadUrlResponseCopyWith<ProofUploadUrlResponse> get copyWith => _$ProofUploadUrlResponseCopyWithImpl<ProofUploadUrlResponse>(this as ProofUploadUrlResponse, _$identity);

  /// Serializes this ProofUploadUrlResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProofUploadUrlResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProofUploadUrlResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProofUploadUrlResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as ProofUploadUrlResponse;
  return 'ProofUploadUrlResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ProofUploadUrlResponseCopyWith<$Res>  {
  factory $ProofUploadUrlResponseCopyWith(ProofUploadUrlResponse value, $Res Function(ProofUploadUrlResponse) _then) = _$ProofUploadUrlResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, ProofUploadUrlDto? data
});


$ProofUploadUrlDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$ProofUploadUrlResponseCopyWithImpl<$Res>
    implements $ProofUploadUrlResponseCopyWith<$Res> {
  _$ProofUploadUrlResponseCopyWithImpl(this._self, this._then);

  final ProofUploadUrlResponse _self;
  final $Res Function(ProofUploadUrlResponse) _then;

/// Create a copy of ProofUploadUrlResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(ProofUploadUrlResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ProofUploadUrlDto?,
  ));
}
/// Create a copy of ProofUploadUrlResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProofUploadUrlDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ProofUploadUrlDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProofUploadUrlResponse].
extension ProofUploadUrlResponsePatterns on ProofUploadUrlResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProofUploadUrlResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProofUploadUrlResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProofUploadUrlResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProofUploadUrlResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProofUploadUrlResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProofUploadUrlResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  ProofUploadUrlDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProofUploadUrlResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  ProofUploadUrlDto? data)  $default,) {final _that = this;
switch (_that) {
case _ProofUploadUrlResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  ProofUploadUrlDto? data)?  $default,) {final _that = this;
switch (_that) {
case _ProofUploadUrlResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProofUploadUrlResponse implements ProofUploadUrlResponse {
  const _ProofUploadUrlResponse({this.success, this.message, this.data});
  factory _ProofUploadUrlResponse.fromJson(Map<String, dynamic> json) => _$ProofUploadUrlResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  ProofUploadUrlDto? data;

/// Create a copy of ProofUploadUrlResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProofUploadUrlResponseCopyWith<_ProofUploadUrlResponse> get copyWith => __$ProofUploadUrlResponseCopyWithImpl<_ProofUploadUrlResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProofUploadUrlResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProofUploadUrlResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'ProofUploadUrlResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ProofUploadUrlResponseCopyWith<$Res> implements $ProofUploadUrlResponseCopyWith<$Res> {
  factory _$ProofUploadUrlResponseCopyWith(_ProofUploadUrlResponse value, $Res Function(_ProofUploadUrlResponse) _then) = __$ProofUploadUrlResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, ProofUploadUrlDto? data
});


@override $ProofUploadUrlDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$ProofUploadUrlResponseCopyWithImpl<$Res>
    implements _$ProofUploadUrlResponseCopyWith<$Res> {
  __$ProofUploadUrlResponseCopyWithImpl(this._self, this._then);

  final _ProofUploadUrlResponse _self;
  final $Res Function(_ProofUploadUrlResponse) _then;

/// Create a copy of ProofUploadUrlResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_ProofUploadUrlResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ProofUploadUrlDto?,
  ));
}

/// Create a copy of ProofUploadUrlResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProofUploadUrlDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ProofUploadUrlDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
