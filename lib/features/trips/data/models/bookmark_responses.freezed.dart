// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmark_responses.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookmarkStatusResponse {

 bool? get success; String? get message; BookmarkStatus? get data;
/// Create a copy of BookmarkStatusResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarkStatusResponseCopyWith<BookmarkStatusResponse> get copyWith => _$BookmarkStatusResponseCopyWithImpl<BookmarkStatusResponse>(this as BookmarkStatusResponse, _$identity);

  /// Serializes this BookmarkStatusResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookmarkStatusResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarkStatusResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookmarkStatusResponse;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as BookmarkStatusResponse;
  return 'BookmarkStatusResponse(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $BookmarkStatusResponseCopyWith<$Res>  {
  factory $BookmarkStatusResponseCopyWith(BookmarkStatusResponse value, $Res Function(BookmarkStatusResponse) _then) = _$BookmarkStatusResponseCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, BookmarkStatus? data
});


$BookmarkStatusCopyWith<$Res>? get data;

}
/// @nodoc
class _$BookmarkStatusResponseCopyWithImpl<$Res>
    implements $BookmarkStatusResponseCopyWith<$Res> {
  _$BookmarkStatusResponseCopyWithImpl(this._self, this._then);

  final BookmarkStatusResponse _self;
  final $Res Function(BookmarkStatusResponse) _then;

/// Create a copy of BookmarkStatusResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(BookmarkStatusResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as BookmarkStatus?,
  ));
}
/// Create a copy of BookmarkStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookmarkStatusCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $BookmarkStatusCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookmarkStatusResponse].
extension BookmarkStatusResponsePatterns on BookmarkStatusResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookmarkStatusResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookmarkStatusResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookmarkStatusResponse value)  $default,){
final _that = this;
switch (_that) {
case _BookmarkStatusResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookmarkStatusResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BookmarkStatusResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  BookmarkStatus? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookmarkStatusResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  BookmarkStatus? data)  $default,) {final _that = this;
switch (_that) {
case _BookmarkStatusResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  BookmarkStatus? data)?  $default,) {final _that = this;
switch (_that) {
case _BookmarkStatusResponse() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookmarkStatusResponse implements BookmarkStatusResponse {
  const _BookmarkStatusResponse({this.success, this.message, this.data});
  factory _BookmarkStatusResponse.fromJson(Map<String, dynamic> json) => _$BookmarkStatusResponseFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  BookmarkStatus? data;

/// Create a copy of BookmarkStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookmarkStatusResponseCopyWith<_BookmarkStatusResponse> get copyWith => __$BookmarkStatusResponseCopyWithImpl<_BookmarkStatusResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookmarkStatusResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookmarkStatusResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'BookmarkStatusResponse(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$BookmarkStatusResponseCopyWith<$Res> implements $BookmarkStatusResponseCopyWith<$Res> {
  factory _$BookmarkStatusResponseCopyWith(_BookmarkStatusResponse value, $Res Function(_BookmarkStatusResponse) _then) = __$BookmarkStatusResponseCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, BookmarkStatus? data
});


@override $BookmarkStatusCopyWith<$Res>? get data;

}
/// @nodoc
class __$BookmarkStatusResponseCopyWithImpl<$Res>
    implements _$BookmarkStatusResponseCopyWith<$Res> {
  __$BookmarkStatusResponseCopyWithImpl(this._self, this._then);

  final _BookmarkStatusResponse _self;
  final $Res Function(_BookmarkStatusResponse) _then;

/// Create a copy of BookmarkStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_BookmarkStatusResponse(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as BookmarkStatus?,
  ));
}

/// Create a copy of BookmarkStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookmarkStatusCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $BookmarkStatusCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$BookmarkStatus {

 int get tripId; bool get bookmarked;
/// Create a copy of BookmarkStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarkStatusCopyWith<BookmarkStatus> get copyWith => _$BookmarkStatusCopyWithImpl<BookmarkStatus>(this as BookmarkStatus, _$identity);

  /// Serializes this BookmarkStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookmarkStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarkStatus&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.bookmarked, _this.bookmarked) || other.bookmarked == _this.bookmarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookmarkStatus;
  return Object.hash(runtimeType,_this.tripId,_this.bookmarked);
}

@override
String toString() {
  final _this = this as BookmarkStatus;
  return 'BookmarkStatus(tripId: ${_this.tripId}, bookmarked: ${_this.bookmarked})';
}


}

/// @nodoc
abstract mixin class $BookmarkStatusCopyWith<$Res>  {
  factory $BookmarkStatusCopyWith(BookmarkStatus value, $Res Function(BookmarkStatus) _then) = _$BookmarkStatusCopyWithImpl;
@useResult
$Res call({
 int tripId, bool bookmarked
});




}
/// @nodoc
class _$BookmarkStatusCopyWithImpl<$Res>
    implements $BookmarkStatusCopyWith<$Res> {
  _$BookmarkStatusCopyWithImpl(this._self, this._then);

  final BookmarkStatus _self;
  final $Res Function(BookmarkStatus) _then;

/// Create a copy of BookmarkStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tripId = null,Object? bookmarked = null,}) {
  return _then(BookmarkStatus(
tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,bookmarked: null == bookmarked ? _self.bookmarked : bookmarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BookmarkStatus].
extension BookmarkStatusPatterns on BookmarkStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookmarkStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookmarkStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookmarkStatus value)  $default,){
final _that = this;
switch (_that) {
case _BookmarkStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookmarkStatus value)?  $default,){
final _that = this;
switch (_that) {
case _BookmarkStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tripId,  bool bookmarked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookmarkStatus() when $default != null:
return $default(_that.tripId,_that.bookmarked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tripId,  bool bookmarked)  $default,) {final _that = this;
switch (_that) {
case _BookmarkStatus():
return $default(_that.tripId,_that.bookmarked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tripId,  bool bookmarked)?  $default,) {final _that = this;
switch (_that) {
case _BookmarkStatus() when $default != null:
return $default(_that.tripId,_that.bookmarked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookmarkStatus implements BookmarkStatus {
  const _BookmarkStatus({required this.tripId, required this.bookmarked});
  factory _BookmarkStatus.fromJson(Map<String, dynamic> json) => _$BookmarkStatusFromJson(json);

@override final  int tripId;
@override final  bool bookmarked;

/// Create a copy of BookmarkStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookmarkStatusCopyWith<_BookmarkStatus> get copyWith => __$BookmarkStatusCopyWithImpl<_BookmarkStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookmarkStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookmarkStatus&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.bookmarked, bookmarked) || other.bookmarked == bookmarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tripId,bookmarked);
}

@override
String toString() {
    return 'BookmarkStatus(tripId: $tripId, bookmarked: $bookmarked)';
}


}

/// @nodoc
abstract mixin class _$BookmarkStatusCopyWith<$Res> implements $BookmarkStatusCopyWith<$Res> {
  factory _$BookmarkStatusCopyWith(_BookmarkStatus value, $Res Function(_BookmarkStatus) _then) = __$BookmarkStatusCopyWithImpl;
@override @useResult
$Res call({
 int tripId, bool bookmarked
});




}
/// @nodoc
class __$BookmarkStatusCopyWithImpl<$Res>
    implements _$BookmarkStatusCopyWith<$Res> {
  __$BookmarkStatusCopyWithImpl(this._self, this._then);

  final _BookmarkStatus _self;
  final $Res Function(_BookmarkStatus) _then;

/// Create a copy of BookmarkStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tripId = null,Object? bookmarked = null,}) {
  return _then(_BookmarkStatus(
tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,bookmarked: null == bookmarked ? _self.bookmarked : bookmarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
