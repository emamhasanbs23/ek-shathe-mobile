// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_invitation_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TripInvitationDto {

 int get id; int get tripId; int get invitedUserId; int get invitedBy; String? get userName; String? get avatarUrl; String get status; DateTime? get decidedAt; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of TripInvitationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripInvitationDtoCopyWith<TripInvitationDto> get copyWith => _$TripInvitationDtoCopyWithImpl<TripInvitationDto>(this as TripInvitationDto, _$identity);

  /// Serializes this TripInvitationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TripInvitationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripInvitationDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.invitedUserId, _this.invitedUserId) || other.invitedUserId == _this.invitedUserId)&&(identical(other.invitedBy, _this.invitedBy) || other.invitedBy == _this.invitedBy)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.decidedAt, _this.decidedAt) || other.decidedAt == _this.decidedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TripInvitationDto;
  return Object.hash(runtimeType,_this.id,_this.tripId,_this.invitedUserId,_this.invitedBy,_this.userName,_this.avatarUrl,_this.status,_this.decidedAt,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as TripInvitationDto;
  return 'TripInvitationDto(id: ${_this.id}, tripId: ${_this.tripId}, invitedUserId: ${_this.invitedUserId}, invitedBy: ${_this.invitedBy}, userName: ${_this.userName}, avatarUrl: ${_this.avatarUrl}, status: ${_this.status}, decidedAt: ${_this.decidedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $TripInvitationDtoCopyWith<$Res>  {
  factory $TripInvitationDtoCopyWith(TripInvitationDto value, $Res Function(TripInvitationDto) _then) = _$TripInvitationDtoCopyWithImpl;
@useResult
$Res call({
 int id, int tripId, int invitedUserId, int invitedBy, String? userName, String? avatarUrl, String status, DateTime? decidedAt, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$TripInvitationDtoCopyWithImpl<$Res>
    implements $TripInvitationDtoCopyWith<$Res> {
  _$TripInvitationDtoCopyWithImpl(this._self, this._then);

  final TripInvitationDto _self;
  final $Res Function(TripInvitationDto) _then;

/// Create a copy of TripInvitationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? invitedUserId = null,Object? invitedBy = null,Object? userName = freezed,Object? avatarUrl = freezed,Object? status = null,Object? decidedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(TripInvitationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,invitedUserId: null == invitedUserId ? _self.invitedUserId : invitedUserId // ignore: cast_nullable_to_non_nullable
as int,invitedBy: null == invitedBy ? _self.invitedBy : invitedBy // ignore: cast_nullable_to_non_nullable
as int,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TripInvitationDto].
extension TripInvitationDtoPatterns on TripInvitationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripInvitationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripInvitationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripInvitationDto value)  $default,){
final _that = this;
switch (_that) {
case _TripInvitationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripInvitationDto value)?  $default,){
final _that = this;
switch (_that) {
case _TripInvitationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int tripId,  int invitedUserId,  int invitedBy,  String? userName,  String? avatarUrl,  String status,  DateTime? decidedAt,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripInvitationDto() when $default != null:
return $default(_that.id,_that.tripId,_that.invitedUserId,_that.invitedBy,_that.userName,_that.avatarUrl,_that.status,_that.decidedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int tripId,  int invitedUserId,  int invitedBy,  String? userName,  String? avatarUrl,  String status,  DateTime? decidedAt,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TripInvitationDto():
return $default(_that.id,_that.tripId,_that.invitedUserId,_that.invitedBy,_that.userName,_that.avatarUrl,_that.status,_that.decidedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int tripId,  int invitedUserId,  int invitedBy,  String? userName,  String? avatarUrl,  String status,  DateTime? decidedAt,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TripInvitationDto() when $default != null:
return $default(_that.id,_that.tripId,_that.invitedUserId,_that.invitedBy,_that.userName,_that.avatarUrl,_that.status,_that.decidedAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripInvitationDto implements TripInvitationDto {
  const _TripInvitationDto({required this.id, required this.tripId, required this.invitedUserId, required this.invitedBy, this.userName, this.avatarUrl, required this.status, this.decidedAt, this.createdAt, this.updatedAt});
  factory _TripInvitationDto.fromJson(Map<String, dynamic> json) => _$TripInvitationDtoFromJson(json);

@override final  int id;
@override final  int tripId;
@override final  int invitedUserId;
@override final  int invitedBy;
@override final  String? userName;
@override final  String? avatarUrl;
@override final  String status;
@override final  DateTime? decidedAt;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of TripInvitationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripInvitationDtoCopyWith<_TripInvitationDto> get copyWith => __$TripInvitationDtoCopyWithImpl<_TripInvitationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripInvitationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripInvitationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.invitedUserId, invitedUserId) || other.invitedUserId == invitedUserId)&&(identical(other.invitedBy, invitedBy) || other.invitedBy == invitedBy)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tripId,invitedUserId,invitedBy,userName,avatarUrl,status,decidedAt,createdAt,updatedAt);
}

@override
String toString() {
    return 'TripInvitationDto(id: $id, tripId: $tripId, invitedUserId: $invitedUserId, invitedBy: $invitedBy, userName: $userName, avatarUrl: $avatarUrl, status: $status, decidedAt: $decidedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TripInvitationDtoCopyWith<$Res> implements $TripInvitationDtoCopyWith<$Res> {
  factory _$TripInvitationDtoCopyWith(_TripInvitationDto value, $Res Function(_TripInvitationDto) _then) = __$TripInvitationDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, int tripId, int invitedUserId, int invitedBy, String? userName, String? avatarUrl, String status, DateTime? decidedAt, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$TripInvitationDtoCopyWithImpl<$Res>
    implements _$TripInvitationDtoCopyWith<$Res> {
  __$TripInvitationDtoCopyWithImpl(this._self, this._then);

  final _TripInvitationDto _self;
  final $Res Function(_TripInvitationDto) _then;

/// Create a copy of TripInvitationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? invitedUserId = null,Object? invitedBy = null,Object? userName = freezed,Object? avatarUrl = freezed,Object? status = null,Object? decidedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_TripInvitationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,invitedUserId: null == invitedUserId ? _self.invitedUserId : invitedUserId // ignore: cast_nullable_to_non_nullable
as int,invitedBy: null == invitedBy ? _self.invitedBy : invitedBy // ignore: cast_nullable_to_non_nullable
as int,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$InvitableUserDto {

 int get id; String get name; String? get emailMasked; String? get avatarUrl; String? get invitationStatus;
/// Create a copy of InvitableUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvitableUserDtoCopyWith<InvitableUserDto> get copyWith => _$InvitableUserDtoCopyWithImpl<InvitableUserDto>(this as InvitableUserDto, _$identity);

  /// Serializes this InvitableUserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InvitableUserDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvitableUserDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.emailMasked, _this.emailMasked) || other.emailMasked == _this.emailMasked)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.invitationStatus, _this.invitationStatus) || other.invitationStatus == _this.invitationStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InvitableUserDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.emailMasked,_this.avatarUrl,_this.invitationStatus);
}

@override
String toString() {
  final _this = this as InvitableUserDto;
  return 'InvitableUserDto(id: ${_this.id}, name: ${_this.name}, emailMasked: ${_this.emailMasked}, avatarUrl: ${_this.avatarUrl}, invitationStatus: ${_this.invitationStatus})';
}


}

/// @nodoc
abstract mixin class $InvitableUserDtoCopyWith<$Res>  {
  factory $InvitableUserDtoCopyWith(InvitableUserDto value, $Res Function(InvitableUserDto) _then) = _$InvitableUserDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? emailMasked, String? avatarUrl, String? invitationStatus
});




}
/// @nodoc
class _$InvitableUserDtoCopyWithImpl<$Res>
    implements $InvitableUserDtoCopyWith<$Res> {
  _$InvitableUserDtoCopyWithImpl(this._self, this._then);

  final InvitableUserDto _self;
  final $Res Function(InvitableUserDto) _then;

/// Create a copy of InvitableUserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? emailMasked = freezed,Object? avatarUrl = freezed,Object? invitationStatus = freezed,}) {
  return _then(InvitableUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,emailMasked: freezed == emailMasked ? _self.emailMasked : emailMasked // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,invitationStatus: freezed == invitationStatus ? _self.invitationStatus : invitationStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InvitableUserDto].
extension InvitableUserDtoPatterns on InvitableUserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvitableUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvitableUserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvitableUserDto value)  $default,){
final _that = this;
switch (_that) {
case _InvitableUserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvitableUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _InvitableUserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? emailMasked,  String? avatarUrl,  String? invitationStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvitableUserDto() when $default != null:
return $default(_that.id,_that.name,_that.emailMasked,_that.avatarUrl,_that.invitationStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? emailMasked,  String? avatarUrl,  String? invitationStatus)  $default,) {final _that = this;
switch (_that) {
case _InvitableUserDto():
return $default(_that.id,_that.name,_that.emailMasked,_that.avatarUrl,_that.invitationStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? emailMasked,  String? avatarUrl,  String? invitationStatus)?  $default,) {final _that = this;
switch (_that) {
case _InvitableUserDto() when $default != null:
return $default(_that.id,_that.name,_that.emailMasked,_that.avatarUrl,_that.invitationStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvitableUserDto implements InvitableUserDto {
  const _InvitableUserDto({required this.id, required this.name, this.emailMasked, this.avatarUrl, this.invitationStatus});
  factory _InvitableUserDto.fromJson(Map<String, dynamic> json) => _$InvitableUserDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? emailMasked;
@override final  String? avatarUrl;
@override final  String? invitationStatus;

/// Create a copy of InvitableUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvitableUserDtoCopyWith<_InvitableUserDto> get copyWith => __$InvitableUserDtoCopyWithImpl<_InvitableUserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvitableUserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvitableUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.emailMasked, emailMasked) || other.emailMasked == emailMasked)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.invitationStatus, invitationStatus) || other.invitationStatus == invitationStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,emailMasked,avatarUrl,invitationStatus);
}

@override
String toString() {
    return 'InvitableUserDto(id: $id, name: $name, emailMasked: $emailMasked, avatarUrl: $avatarUrl, invitationStatus: $invitationStatus)';
}


}

/// @nodoc
abstract mixin class _$InvitableUserDtoCopyWith<$Res> implements $InvitableUserDtoCopyWith<$Res> {
  factory _$InvitableUserDtoCopyWith(_InvitableUserDto value, $Res Function(_InvitableUserDto) _then) = __$InvitableUserDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? emailMasked, String? avatarUrl, String? invitationStatus
});




}
/// @nodoc
class __$InvitableUserDtoCopyWithImpl<$Res>
    implements _$InvitableUserDtoCopyWith<$Res> {
  __$InvitableUserDtoCopyWithImpl(this._self, this._then);

  final _InvitableUserDto _self;
  final $Res Function(_InvitableUserDto) _then;

/// Create a copy of InvitableUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? emailMasked = freezed,Object? avatarUrl = freezed,Object? invitationStatus = freezed,}) {
  return _then(_InvitableUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,emailMasked: freezed == emailMasked ? _self.emailMasked : emailMasked // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,invitationStatus: freezed == invitationStatus ? _self.invitationStatus : invitationStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
