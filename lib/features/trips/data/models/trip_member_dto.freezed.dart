// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_member_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TripMemberDto {

 int get id; int get tripId; int get userId; String? get userName; String? get avatarUrl; String get role; String get status; DateTime? get joinedAt; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of TripMemberDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripMemberDtoCopyWith<TripMemberDto> get copyWith => _$TripMemberDtoCopyWithImpl<TripMemberDto>(this as TripMemberDto, _$identity);

  /// Serializes this TripMemberDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TripMemberDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripMemberDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.joinedAt, _this.joinedAt) || other.joinedAt == _this.joinedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TripMemberDto;
  return Object.hash(runtimeType,_this.id,_this.tripId,_this.userId,_this.userName,_this.avatarUrl,_this.role,_this.status,_this.joinedAt,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as TripMemberDto;
  return 'TripMemberDto(id: ${_this.id}, tripId: ${_this.tripId}, userId: ${_this.userId}, userName: ${_this.userName}, avatarUrl: ${_this.avatarUrl}, role: ${_this.role}, status: ${_this.status}, joinedAt: ${_this.joinedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $TripMemberDtoCopyWith<$Res>  {
  factory $TripMemberDtoCopyWith(TripMemberDto value, $Res Function(TripMemberDto) _then) = _$TripMemberDtoCopyWithImpl;
@useResult
$Res call({
 int id, int tripId, int userId, String? userName, String? avatarUrl, String role, String status, DateTime? joinedAt, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$TripMemberDtoCopyWithImpl<$Res>
    implements $TripMemberDtoCopyWith<$Res> {
  _$TripMemberDtoCopyWithImpl(this._self, this._then);

  final TripMemberDto _self;
  final $Res Function(TripMemberDto) _then;

/// Create a copy of TripMemberDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? userName = freezed,Object? avatarUrl = freezed,Object? role = null,Object? status = null,Object? joinedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(TripMemberDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TripMemberDto].
extension TripMemberDtoPatterns on TripMemberDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripMemberDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripMemberDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripMemberDto value)  $default,){
final _that = this;
switch (_that) {
case _TripMemberDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripMemberDto value)?  $default,){
final _that = this;
switch (_that) {
case _TripMemberDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int tripId,  int userId,  String? userName,  String? avatarUrl,  String role,  String status,  DateTime? joinedAt,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripMemberDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.userName,_that.avatarUrl,_that.role,_that.status,_that.joinedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int tripId,  int userId,  String? userName,  String? avatarUrl,  String role,  String status,  DateTime? joinedAt,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TripMemberDto():
return $default(_that.id,_that.tripId,_that.userId,_that.userName,_that.avatarUrl,_that.role,_that.status,_that.joinedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int tripId,  int userId,  String? userName,  String? avatarUrl,  String role,  String status,  DateTime? joinedAt,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TripMemberDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.userName,_that.avatarUrl,_that.role,_that.status,_that.joinedAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripMemberDto implements TripMemberDto {
  const _TripMemberDto({required this.id, required this.tripId, required this.userId, this.userName, this.avatarUrl, required this.role, required this.status, this.joinedAt, this.createdAt, this.updatedAt});
  factory _TripMemberDto.fromJson(Map<String, dynamic> json) => _$TripMemberDtoFromJson(json);

@override final  int id;
@override final  int tripId;
@override final  int userId;
@override final  String? userName;
@override final  String? avatarUrl;
@override final  String role;
@override final  String status;
@override final  DateTime? joinedAt;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of TripMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripMemberDtoCopyWith<_TripMemberDto> get copyWith => __$TripMemberDtoCopyWithImpl<_TripMemberDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripMemberDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripMemberDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tripId,userId,userName,avatarUrl,role,status,joinedAt,createdAt,updatedAt);
}

@override
String toString() {
    return 'TripMemberDto(id: $id, tripId: $tripId, userId: $userId, userName: $userName, avatarUrl: $avatarUrl, role: $role, status: $status, joinedAt: $joinedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TripMemberDtoCopyWith<$Res> implements $TripMemberDtoCopyWith<$Res> {
  factory _$TripMemberDtoCopyWith(_TripMemberDto value, $Res Function(_TripMemberDto) _then) = __$TripMemberDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, int tripId, int userId, String? userName, String? avatarUrl, String role, String status, DateTime? joinedAt, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$TripMemberDtoCopyWithImpl<$Res>
    implements _$TripMemberDtoCopyWith<$Res> {
  __$TripMemberDtoCopyWithImpl(this._self, this._then);

  final _TripMemberDto _self;
  final $Res Function(_TripMemberDto) _then;

/// Create a copy of TripMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? userName = freezed,Object? avatarUrl = freezed,Object? role = null,Object? status = null,Object? joinedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_TripMemberDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
