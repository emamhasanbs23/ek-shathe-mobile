// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_responses.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExpenseResponse {

 bool? get success; String? get message; ExpenseDto? get data;
/// Create a copy of ExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseResponseCopyWith<ExpenseResponse> get copyWith => _$ExpenseResponseCopyWithImpl<ExpenseResponse>(this as ExpenseResponse, _$identity);

  /// Serializes this ExpenseResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExpenseResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExpenseResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as ExpenseResponse;
  return 'ExpenseResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ExpenseResponseCopyWith<$Res>  {
  factory $ExpenseResponseCopyWith(ExpenseResponse value, $Res Function(ExpenseResponse) _then) = _$ExpenseResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, ExpenseDto? data
});


$ExpenseDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$ExpenseResponseCopyWithImpl<$Res>
    implements $ExpenseResponseCopyWith<$Res> {
  _$ExpenseResponseCopyWithImpl(this._self, this._then);

  final ExpenseResponse _self;
  final $Res Function(ExpenseResponse) _then;

/// Create a copy of ExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(ExpenseResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ExpenseDto?,
  ));
}
/// Create a copy of ExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExpenseDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ExpenseDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ExpenseResponse].
extension ExpenseResponsePatterns on ExpenseResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  ExpenseDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  ExpenseDto? data)  $default,) {final _that = this;
switch (_that) {
case _ExpenseResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  ExpenseDto? data)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseResponse implements ExpenseResponse {
  const _ExpenseResponse({this.success, this.message, this.data});
  factory _ExpenseResponse.fromJson(Map<String, dynamic> json) => _$ExpenseResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  ExpenseDto? data;

/// Create a copy of ExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseResponseCopyWith<_ExpenseResponse> get copyWith => __$ExpenseResponseCopyWithImpl<_ExpenseResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'ExpenseResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ExpenseResponseCopyWith<$Res> implements $ExpenseResponseCopyWith<$Res> {
  factory _$ExpenseResponseCopyWith(_ExpenseResponse value, $Res Function(_ExpenseResponse) _then) = __$ExpenseResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, ExpenseDto? data
});


@override $ExpenseDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$ExpenseResponseCopyWithImpl<$Res>
    implements _$ExpenseResponseCopyWith<$Res> {
  __$ExpenseResponseCopyWithImpl(this._self, this._then);

  final _ExpenseResponse _self;
  final $Res Function(_ExpenseResponse) _then;

/// Create a copy of ExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_ExpenseResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ExpenseDto?,
  ));
}

/// Create a copy of ExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExpenseDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ExpenseDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$ExpenseListResponse {

 bool? get success; String? get message; List<ExpenseDto> get data;
/// Create a copy of ExpenseListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseListResponseCopyWith<ExpenseListResponse> get copyWith => _$ExpenseListResponseCopyWithImpl<ExpenseListResponse>(this as ExpenseListResponse, _$identity);

  /// Serializes this ExpenseListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExpenseListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseListResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExpenseListResponse;
  return Object.hash(runtimeType,_this.success,_this.message,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as ExpenseListResponse;
  return 'ExpenseListResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ExpenseListResponseCopyWith<$Res>  {
  factory $ExpenseListResponseCopyWith(ExpenseListResponse value, $Res Function(ExpenseListResponse) _then) = _$ExpenseListResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, List<ExpenseDto> data
});




}
/// @nodoc
class _$ExpenseListResponseCopyWithImpl<$Res>
    implements $ExpenseListResponseCopyWith<$Res> {
  _$ExpenseListResponseCopyWithImpl(this._self, this._then);

  final ExpenseListResponse _self;
  final $Res Function(ExpenseListResponse) _then;

/// Create a copy of ExpenseListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(ExpenseListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<ExpenseDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseListResponse].
extension ExpenseListResponsePatterns on ExpenseListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<ExpenseDto> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<ExpenseDto> data)  $default,) {final _that = this;
switch (_that) {
case _ExpenseListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  List<ExpenseDto> data)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseListResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseListResponse implements ExpenseListResponse {
  const _ExpenseListResponse({this.success, this.message,  List<ExpenseDto> data = const []}): _data = data;
  factory _ExpenseListResponse.fromJson(Map<String, dynamic> json) => _$ExpenseListResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
 final  List<ExpenseDto> _data;
@override@JsonKey() List<ExpenseDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of ExpenseListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseListResponseCopyWith<_ExpenseListResponse> get copyWith => __$ExpenseListResponseCopyWithImpl<_ExpenseListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseListResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'ExpenseListResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ExpenseListResponseCopyWith<$Res> implements $ExpenseListResponseCopyWith<$Res> {
  factory _$ExpenseListResponseCopyWith(_ExpenseListResponse value, $Res Function(_ExpenseListResponse) _then) = __$ExpenseListResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, List<ExpenseDto> data
});




}
/// @nodoc
class __$ExpenseListResponseCopyWithImpl<$Res>
    implements _$ExpenseListResponseCopyWith<$Res> {
  __$ExpenseListResponseCopyWithImpl(this._self, this._then);

  final _ExpenseListResponse _self;
  final $Res Function(_ExpenseListResponse) _then;

/// Create a copy of ExpenseListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(_ExpenseListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<ExpenseDto>,
  ));
}


}


/// @nodoc
mixin _$ExpenseAdjustmentResponse {

 bool? get success; String? get message; ExpenseAdjustmentDto? get data;
/// Create a copy of ExpenseAdjustmentResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseAdjustmentResponseCopyWith<ExpenseAdjustmentResponse> get copyWith => _$ExpenseAdjustmentResponseCopyWithImpl<ExpenseAdjustmentResponse>(this as ExpenseAdjustmentResponse, _$identity);

  /// Serializes this ExpenseAdjustmentResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExpenseAdjustmentResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseAdjustmentResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExpenseAdjustmentResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as ExpenseAdjustmentResponse;
  return 'ExpenseAdjustmentResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ExpenseAdjustmentResponseCopyWith<$Res>  {
  factory $ExpenseAdjustmentResponseCopyWith(ExpenseAdjustmentResponse value, $Res Function(ExpenseAdjustmentResponse) _then) = _$ExpenseAdjustmentResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, ExpenseAdjustmentDto? data
});


$ExpenseAdjustmentDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$ExpenseAdjustmentResponseCopyWithImpl<$Res>
    implements $ExpenseAdjustmentResponseCopyWith<$Res> {
  _$ExpenseAdjustmentResponseCopyWithImpl(this._self, this._then);

  final ExpenseAdjustmentResponse _self;
  final $Res Function(ExpenseAdjustmentResponse) _then;

/// Create a copy of ExpenseAdjustmentResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(ExpenseAdjustmentResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ExpenseAdjustmentDto?,
  ));
}
/// Create a copy of ExpenseAdjustmentResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExpenseAdjustmentDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ExpenseAdjustmentDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ExpenseAdjustmentResponse].
extension ExpenseAdjustmentResponsePatterns on ExpenseAdjustmentResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseAdjustmentResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseAdjustmentResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseAdjustmentResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseAdjustmentResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseAdjustmentResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseAdjustmentResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  ExpenseAdjustmentDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseAdjustmentResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  ExpenseAdjustmentDto? data)  $default,) {final _that = this;
switch (_that) {
case _ExpenseAdjustmentResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  ExpenseAdjustmentDto? data)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseAdjustmentResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseAdjustmentResponse implements ExpenseAdjustmentResponse {
  const _ExpenseAdjustmentResponse({this.success, this.message, this.data});
  factory _ExpenseAdjustmentResponse.fromJson(Map<String, dynamic> json) => _$ExpenseAdjustmentResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  ExpenseAdjustmentDto? data;

/// Create a copy of ExpenseAdjustmentResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseAdjustmentResponseCopyWith<_ExpenseAdjustmentResponse> get copyWith => __$ExpenseAdjustmentResponseCopyWithImpl<_ExpenseAdjustmentResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseAdjustmentResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseAdjustmentResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'ExpenseAdjustmentResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ExpenseAdjustmentResponseCopyWith<$Res> implements $ExpenseAdjustmentResponseCopyWith<$Res> {
  factory _$ExpenseAdjustmentResponseCopyWith(_ExpenseAdjustmentResponse value, $Res Function(_ExpenseAdjustmentResponse) _then) = __$ExpenseAdjustmentResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, ExpenseAdjustmentDto? data
});


@override $ExpenseAdjustmentDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$ExpenseAdjustmentResponseCopyWithImpl<$Res>
    implements _$ExpenseAdjustmentResponseCopyWith<$Res> {
  __$ExpenseAdjustmentResponseCopyWithImpl(this._self, this._then);

  final _ExpenseAdjustmentResponse _self;
  final $Res Function(_ExpenseAdjustmentResponse) _then;

/// Create a copy of ExpenseAdjustmentResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_ExpenseAdjustmentResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ExpenseAdjustmentDto?,
  ));
}

/// Create a copy of ExpenseAdjustmentResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExpenseAdjustmentDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ExpenseAdjustmentDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$ExpenseAdjustmentListResponse {

 bool? get success; String? get message; List<ExpenseAdjustmentDto> get data;
/// Create a copy of ExpenseAdjustmentListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseAdjustmentListResponseCopyWith<ExpenseAdjustmentListResponse> get copyWith => _$ExpenseAdjustmentListResponseCopyWithImpl<ExpenseAdjustmentListResponse>(this as ExpenseAdjustmentListResponse, _$identity);

  /// Serializes this ExpenseAdjustmentListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExpenseAdjustmentListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseAdjustmentListResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExpenseAdjustmentListResponse;
  return Object.hash(runtimeType,_this.success,_this.message,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as ExpenseAdjustmentListResponse;
  return 'ExpenseAdjustmentListResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ExpenseAdjustmentListResponseCopyWith<$Res>  {
  factory $ExpenseAdjustmentListResponseCopyWith(ExpenseAdjustmentListResponse value, $Res Function(ExpenseAdjustmentListResponse) _then) = _$ExpenseAdjustmentListResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, List<ExpenseAdjustmentDto> data
});




}
/// @nodoc
class _$ExpenseAdjustmentListResponseCopyWithImpl<$Res>
    implements $ExpenseAdjustmentListResponseCopyWith<$Res> {
  _$ExpenseAdjustmentListResponseCopyWithImpl(this._self, this._then);

  final ExpenseAdjustmentListResponse _self;
  final $Res Function(ExpenseAdjustmentListResponse) _then;

/// Create a copy of ExpenseAdjustmentListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(ExpenseAdjustmentListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<ExpenseAdjustmentDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseAdjustmentListResponse].
extension ExpenseAdjustmentListResponsePatterns on ExpenseAdjustmentListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseAdjustmentListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseAdjustmentListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseAdjustmentListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseAdjustmentListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseAdjustmentListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseAdjustmentListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<ExpenseAdjustmentDto> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseAdjustmentListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<ExpenseAdjustmentDto> data)  $default,) {final _that = this;
switch (_that) {
case _ExpenseAdjustmentListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  List<ExpenseAdjustmentDto> data)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseAdjustmentListResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseAdjustmentListResponse implements ExpenseAdjustmentListResponse {
  const _ExpenseAdjustmentListResponse({this.success, this.message,  List<ExpenseAdjustmentDto> data = const []}): _data = data;
  factory _ExpenseAdjustmentListResponse.fromJson(Map<String, dynamic> json) => _$ExpenseAdjustmentListResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
 final  List<ExpenseAdjustmentDto> _data;
@override@JsonKey() List<ExpenseAdjustmentDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of ExpenseAdjustmentListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseAdjustmentListResponseCopyWith<_ExpenseAdjustmentListResponse> get copyWith => __$ExpenseAdjustmentListResponseCopyWithImpl<_ExpenseAdjustmentListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseAdjustmentListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseAdjustmentListResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'ExpenseAdjustmentListResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ExpenseAdjustmentListResponseCopyWith<$Res> implements $ExpenseAdjustmentListResponseCopyWith<$Res> {
  factory _$ExpenseAdjustmentListResponseCopyWith(_ExpenseAdjustmentListResponse value, $Res Function(_ExpenseAdjustmentListResponse) _then) = __$ExpenseAdjustmentListResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, List<ExpenseAdjustmentDto> data
});




}
/// @nodoc
class __$ExpenseAdjustmentListResponseCopyWithImpl<$Res>
    implements _$ExpenseAdjustmentListResponseCopyWith<$Res> {
  __$ExpenseAdjustmentListResponseCopyWithImpl(this._self, this._then);

  final _ExpenseAdjustmentListResponse _self;
  final $Res Function(_ExpenseAdjustmentListResponse) _then;

/// Create a copy of ExpenseAdjustmentListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(_ExpenseAdjustmentListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<ExpenseAdjustmentDto>,
  ));
}


}


/// @nodoc
mixin _$BalanceListResponse {

 bool? get success; String? get message; List<BalanceDto> get data;
/// Create a copy of BalanceListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BalanceListResponseCopyWith<BalanceListResponse> get copyWith => _$BalanceListResponseCopyWithImpl<BalanceListResponse>(this as BalanceListResponse, _$identity);

  /// Serializes this BalanceListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BalanceListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BalanceListResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BalanceListResponse;
  return Object.hash(runtimeType,_this.success,_this.message,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as BalanceListResponse;
  return 'BalanceListResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $BalanceListResponseCopyWith<$Res>  {
  factory $BalanceListResponseCopyWith(BalanceListResponse value, $Res Function(BalanceListResponse) _then) = _$BalanceListResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, List<BalanceDto> data
});




}
/// @nodoc
class _$BalanceListResponseCopyWithImpl<$Res>
    implements $BalanceListResponseCopyWith<$Res> {
  _$BalanceListResponseCopyWithImpl(this._self, this._then);

  final BalanceListResponse _self;
  final $Res Function(BalanceListResponse) _then;

/// Create a copy of BalanceListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(BalanceListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<BalanceDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [BalanceListResponse].
extension BalanceListResponsePatterns on BalanceListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BalanceListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BalanceListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BalanceListResponse value)  $default,){
final _that = this;
switch (_that) {
case _BalanceListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BalanceListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BalanceListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<BalanceDto> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BalanceListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  List<BalanceDto> data)  $default,) {final _that = this;
switch (_that) {
case _BalanceListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  List<BalanceDto> data)?  $default,) {final _that = this;
switch (_that) {
case _BalanceListResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BalanceListResponse implements BalanceListResponse {
  const _BalanceListResponse({this.success, this.message,  List<BalanceDto> data = const []}): _data = data;
  factory _BalanceListResponse.fromJson(Map<String, dynamic> json) => _$BalanceListResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
 final  List<BalanceDto> _data;
@override@JsonKey() List<BalanceDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of BalanceListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BalanceListResponseCopyWith<_BalanceListResponse> get copyWith => __$BalanceListResponseCopyWithImpl<_BalanceListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BalanceListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BalanceListResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'BalanceListResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$BalanceListResponseCopyWith<$Res> implements $BalanceListResponseCopyWith<$Res> {
  factory _$BalanceListResponseCopyWith(_BalanceListResponse value, $Res Function(_BalanceListResponse) _then) = __$BalanceListResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, List<BalanceDto> data
});




}
/// @nodoc
class __$BalanceListResponseCopyWithImpl<$Res>
    implements _$BalanceListResponseCopyWith<$Res> {
  __$BalanceListResponseCopyWithImpl(this._self, this._then);

  final _BalanceListResponse _self;
  final $Res Function(_BalanceListResponse) _then;

/// Create a copy of BalanceListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = null,}) {
  return _then(_BalanceListResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<BalanceDto>,
  ));
}


}


/// @nodoc
mixin _$DeleteExpenseData {

 int get id;
/// Create a copy of DeleteExpenseData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteExpenseDataCopyWith<DeleteExpenseData> get copyWith => _$DeleteExpenseDataCopyWithImpl<DeleteExpenseData>(this as DeleteExpenseData, _$identity);

  /// Serializes this DeleteExpenseData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DeleteExpenseData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteExpenseData&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeleteExpenseData;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as DeleteExpenseData;
  return 'DeleteExpenseData(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $DeleteExpenseDataCopyWith<$Res>  {
  factory $DeleteExpenseDataCopyWith(DeleteExpenseData value, $Res Function(DeleteExpenseData) _then) = _$DeleteExpenseDataCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$DeleteExpenseDataCopyWithImpl<$Res>
    implements $DeleteExpenseDataCopyWith<$Res> {
  _$DeleteExpenseDataCopyWithImpl(this._self, this._then);

  final DeleteExpenseData _self;
  final $Res Function(DeleteExpenseData) _then;

/// Create a copy of DeleteExpenseData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(DeleteExpenseData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DeleteExpenseData].
extension DeleteExpenseDataPatterns on DeleteExpenseData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeleteExpenseData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeleteExpenseData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeleteExpenseData value)  $default,){
final _that = this;
switch (_that) {
case _DeleteExpenseData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeleteExpenseData value)?  $default,){
final _that = this;
switch (_that) {
case _DeleteExpenseData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeleteExpenseData() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id)  $default,) {final _that = this;
switch (_that) {
case _DeleteExpenseData():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id)?  $default,) {final _that = this;
switch (_that) {
case _DeleteExpenseData() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeleteExpenseData implements DeleteExpenseData {
  const _DeleteExpenseData({required this.id});
  factory _DeleteExpenseData.fromJson(Map<String, dynamic> json) => _$DeleteExpenseDataFromJson(json);

@override final  int id;

/// Create a copy of DeleteExpenseData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteExpenseDataCopyWith<_DeleteExpenseData> get copyWith => __$DeleteExpenseDataCopyWithImpl<_DeleteExpenseData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeleteExpenseDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteExpenseData&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'DeleteExpenseData(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteExpenseDataCopyWith<$Res> implements $DeleteExpenseDataCopyWith<$Res> {
  factory _$DeleteExpenseDataCopyWith(_DeleteExpenseData value, $Res Function(_DeleteExpenseData) _then) = __$DeleteExpenseDataCopyWithImpl;
@override @useResult
$Res call({
 int id
});




}
/// @nodoc
class __$DeleteExpenseDataCopyWithImpl<$Res>
    implements _$DeleteExpenseDataCopyWith<$Res> {
  __$DeleteExpenseDataCopyWithImpl(this._self, this._then);

  final _DeleteExpenseData _self;
  final $Res Function(_DeleteExpenseData) _then;

/// Create a copy of DeleteExpenseData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteExpenseData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DeleteExpenseResponse {

 bool? get success; String? get message; DeleteExpenseData? get data;
/// Create a copy of DeleteExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteExpenseResponseCopyWith<DeleteExpenseResponse> get copyWith => _$DeleteExpenseResponseCopyWithImpl<DeleteExpenseResponse>(this as DeleteExpenseResponse, _$identity);

  /// Serializes this DeleteExpenseResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DeleteExpenseResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteExpenseResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeleteExpenseResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as DeleteExpenseResponse;
  return 'DeleteExpenseResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $DeleteExpenseResponseCopyWith<$Res>  {
  factory $DeleteExpenseResponseCopyWith(DeleteExpenseResponse value, $Res Function(DeleteExpenseResponse) _then) = _$DeleteExpenseResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, DeleteExpenseData? data
});


$DeleteExpenseDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$DeleteExpenseResponseCopyWithImpl<$Res>
    implements $DeleteExpenseResponseCopyWith<$Res> {
  _$DeleteExpenseResponseCopyWithImpl(this._self, this._then);

  final DeleteExpenseResponse _self;
  final $Res Function(DeleteExpenseResponse) _then;

/// Create a copy of DeleteExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(DeleteExpenseResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as DeleteExpenseData?,
  ));
}
/// Create a copy of DeleteExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeleteExpenseDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $DeleteExpenseDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeleteExpenseResponse].
extension DeleteExpenseResponsePatterns on DeleteExpenseResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeleteExpenseResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeleteExpenseResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeleteExpenseResponse value)  $default,){
final _that = this;
switch (_that) {
case _DeleteExpenseResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeleteExpenseResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DeleteExpenseResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  DeleteExpenseData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeleteExpenseResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  DeleteExpenseData? data)  $default,) {final _that = this;
switch (_that) {
case _DeleteExpenseResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  DeleteExpenseData? data)?  $default,) {final _that = this;
switch (_that) {
case _DeleteExpenseResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeleteExpenseResponse implements DeleteExpenseResponse {
  const _DeleteExpenseResponse({this.success, this.message, this.data});
  factory _DeleteExpenseResponse.fromJson(Map<String, dynamic> json) => _$DeleteExpenseResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  DeleteExpenseData? data;

/// Create a copy of DeleteExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteExpenseResponseCopyWith<_DeleteExpenseResponse> get copyWith => __$DeleteExpenseResponseCopyWithImpl<_DeleteExpenseResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeleteExpenseResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteExpenseResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'DeleteExpenseResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$DeleteExpenseResponseCopyWith<$Res> implements $DeleteExpenseResponseCopyWith<$Res> {
  factory _$DeleteExpenseResponseCopyWith(_DeleteExpenseResponse value, $Res Function(_DeleteExpenseResponse) _then) = __$DeleteExpenseResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, DeleteExpenseData? data
});


@override $DeleteExpenseDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$DeleteExpenseResponseCopyWithImpl<$Res>
    implements _$DeleteExpenseResponseCopyWith<$Res> {
  __$DeleteExpenseResponseCopyWithImpl(this._self, this._then);

  final _DeleteExpenseResponse _self;
  final $Res Function(_DeleteExpenseResponse) _then;

/// Create a copy of DeleteExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_DeleteExpenseResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as DeleteExpenseData?,
  ));
}

/// Create a copy of DeleteExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeleteExpenseDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $DeleteExpenseDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
