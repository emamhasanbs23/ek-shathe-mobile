// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'join_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JoinRequestDto {

 int get id; int get tripId; int get userId; String? get userName; String? get avatarUrl; String? get message; String get status; DateTime? get decidedAt; int? get decidedBy; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of JoinRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinRequestDtoCopyWith<JoinRequestDto> get copyWith => _$JoinRequestDtoCopyWithImpl<JoinRequestDto>(this as JoinRequestDto, _$identity);

  /// Serializes this JoinRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as JoinRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinRequestDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.decidedAt, _this.decidedAt) || other.decidedAt == _this.decidedAt)&&(identical(other.decidedBy, _this.decidedBy) || other.decidedBy == _this.decidedBy)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as JoinRequestDto;
  return Object.hash(runtimeType,_this.id,_this.tripId,_this.userId,_this.userName,_this.avatarUrl,_this.message,_this.status,_this.decidedAt,_this.decidedBy,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as JoinRequestDto;
  return 'JoinRequestDto(id: ${_this.id}, tripId: ${_this.tripId}, userId: ${_this.userId}, userName: ${_this.userName}, avatarUrl: ${_this.avatarUrl}, message: ${_this.message}, status: ${_this.status}, decidedAt: ${_this.decidedAt}, decidedBy: ${_this.decidedBy}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $JoinRequestDtoCopyWith<$Res>  {
  factory $JoinRequestDtoCopyWith(JoinRequestDto value, $Res Function(JoinRequestDto) _then) = _$JoinRequestDtoCopyWithImpl;
@useResult
$Res call({
 int id, int tripId, int userId, String? userName, String? avatarUrl, String? message, String status, DateTime? decidedAt, int? decidedBy, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$JoinRequestDtoCopyWithImpl<$Res>
    implements $JoinRequestDtoCopyWith<$Res> {
  _$JoinRequestDtoCopyWithImpl(this._self, this._then);

  final JoinRequestDto _self;
  final $Res Function(JoinRequestDto) _then;

/// Create a copy of JoinRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? userName = freezed,Object? avatarUrl = freezed,Object? message = freezed,Object? status = null,Object? decidedAt = freezed,Object? decidedBy = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(JoinRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [JoinRequestDto].
extension JoinRequestDtoPatterns on JoinRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JoinRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JoinRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JoinRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _JoinRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JoinRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _JoinRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int tripId,  int userId,  String? userName,  String? avatarUrl,  String? message,  String status,  DateTime? decidedAt,  int? decidedBy,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JoinRequestDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.userName,_that.avatarUrl,_that.message,_that.status,_that.decidedAt,_that.decidedBy,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int tripId,  int userId,  String? userName,  String? avatarUrl,  String? message,  String status,  DateTime? decidedAt,  int? decidedBy,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _JoinRequestDto():
return $default(_that.id,_that.tripId,_that.userId,_that.userName,_that.avatarUrl,_that.message,_that.status,_that.decidedAt,_that.decidedBy,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int tripId,  int userId,  String? userName,  String? avatarUrl,  String? message,  String status,  DateTime? decidedAt,  int? decidedBy,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _JoinRequestDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.userName,_that.avatarUrl,_that.message,_that.status,_that.decidedAt,_that.decidedBy,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JoinRequestDto implements JoinRequestDto {
  const _JoinRequestDto({required this.id, required this.tripId, required this.userId, this.userName, this.avatarUrl, this.message, required this.status, this.decidedAt, this.decidedBy, this.createdAt, this.updatedAt});
  factory _JoinRequestDto.fromJson(Map<String, dynamic> json) => _$JoinRequestDtoFromJson(json);

@override final  int id;
@override final  int tripId;
@override final  int userId;
@override final  String? userName;
@override final  String? avatarUrl;
@override final  String? message;
@override final  String status;
@override final  DateTime? decidedAt;
@override final  int? decidedBy;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of JoinRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinRequestDtoCopyWith<_JoinRequestDto> get copyWith => __$JoinRequestDtoCopyWithImpl<_JoinRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JoinRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinRequestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.decidedBy, decidedBy) || other.decidedBy == decidedBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tripId,userId,userName,avatarUrl,message,status,decidedAt,decidedBy,createdAt,updatedAt);
}

@override
String toString() {
    return 'JoinRequestDto(id: $id, tripId: $tripId, userId: $userId, userName: $userName, avatarUrl: $avatarUrl, message: $message, status: $status, decidedAt: $decidedAt, decidedBy: $decidedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$JoinRequestDtoCopyWith<$Res> implements $JoinRequestDtoCopyWith<$Res> {
  factory _$JoinRequestDtoCopyWith(_JoinRequestDto value, $Res Function(_JoinRequestDto) _then) = __$JoinRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, int tripId, int userId, String? userName, String? avatarUrl, String? message, String status, DateTime? decidedAt, int? decidedBy, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$JoinRequestDtoCopyWithImpl<$Res>
    implements _$JoinRequestDtoCopyWith<$Res> {
  __$JoinRequestDtoCopyWithImpl(this._self, this._then);

  final _JoinRequestDto _self;
  final $Res Function(_JoinRequestDto) _then;

/// Create a copy of JoinRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? userName = freezed,Object? avatarUrl = freezed,Object? message = freezed,Object? status = null,Object? decidedAt = freezed,Object? decidedBy = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_JoinRequestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
