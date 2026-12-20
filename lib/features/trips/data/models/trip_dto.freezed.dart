// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TripDto {

 int get id; String? get title; String? get description; String? get origin; String get destination; DateTime get startDate; DateTime get endDate; int get capacity; int get organizerId; String get status; int get memberCount; int get seatsLeft; DateTime? get createdAt; DateTime? get updatedAt;/// Only set on Discover: `PENDING` when the viewer already asked to join.
 String? get joinRequestStatus;
/// Create a copy of TripDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripDtoCopyWith<TripDto> get copyWith => _$TripDtoCopyWithImpl<TripDto>(this as TripDto, _$identity);

  /// Serializes this TripDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TripDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&(identical(other.destination, _this.destination) || other.destination == _this.destination)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.organizerId, _this.organizerId) || other.organizerId == _this.organizerId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount)&&(identical(other.seatsLeft, _this.seatsLeft) || other.seatsLeft == _this.seatsLeft)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.joinRequestStatus, _this.joinRequestStatus) || other.joinRequestStatus == _this.joinRequestStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TripDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.origin,_this.destination,_this.startDate,_this.endDate,_this.capacity,_this.organizerId,_this.status,_this.memberCount,_this.seatsLeft,_this.createdAt,_this.updatedAt,_this.joinRequestStatus);
}

@override
String toString() {
  final _this = this as TripDto;
  return 'TripDto(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, origin: ${_this.origin}, destination: ${_this.destination}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, capacity: ${_this.capacity}, organizerId: ${_this.organizerId}, status: ${_this.status}, memberCount: ${_this.memberCount}, seatsLeft: ${_this.seatsLeft}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, joinRequestStatus: ${_this.joinRequestStatus})';
}


}

/// @nodoc
abstract mixin class $TripDtoCopyWith<$Res>  {
  factory $TripDtoCopyWith(TripDto value, $Res Function(TripDto) _then) = _$TripDtoCopyWithImpl;
@useResult
$Res call({
 int id, String? title, String? description, String? origin, String destination, DateTime startDate, DateTime endDate, int capacity, int organizerId, String status, int memberCount, int seatsLeft, DateTime? createdAt, DateTime? updatedAt, String? joinRequestStatus
});




}
/// @nodoc
class _$TripDtoCopyWithImpl<$Res>
    implements $TripDtoCopyWith<$Res> {
  _$TripDtoCopyWithImpl(this._self, this._then);

  final TripDto _self;
  final $Res Function(TripDto) _then;

/// Create a copy of TripDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = freezed,Object? description = freezed,Object? origin = freezed,Object? destination = null,Object? startDate = null,Object? endDate = null,Object? capacity = null,Object? organizerId = null,Object? status = null,Object? memberCount = null,Object? seatsLeft = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? joinRequestStatus = freezed,}) {
  return _then(TripDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String?,destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,organizerId: null == organizerId ? _self.organizerId : organizerId // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,seatsLeft: null == seatsLeft ? _self.seatsLeft : seatsLeft // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,joinRequestStatus: freezed == joinRequestStatus ? _self.joinRequestStatus : joinRequestStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TripDto].
extension TripDtoPatterns on TripDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripDto value)  $default,){
final _that = this;
switch (_that) {
case _TripDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripDto value)?  $default,){
final _that = this;
switch (_that) {
case _TripDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? title,  String? description,  String? origin,  String destination,  DateTime startDate,  DateTime endDate,  int capacity,  int organizerId,  String status,  int memberCount,  int seatsLeft,  DateTime? createdAt,  DateTime? updatedAt,  String? joinRequestStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.origin,_that.destination,_that.startDate,_that.endDate,_that.capacity,_that.organizerId,_that.status,_that.memberCount,_that.seatsLeft,_that.createdAt,_that.updatedAt,_that.joinRequestStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? title,  String? description,  String? origin,  String destination,  DateTime startDate,  DateTime endDate,  int capacity,  int organizerId,  String status,  int memberCount,  int seatsLeft,  DateTime? createdAt,  DateTime? updatedAt,  String? joinRequestStatus)  $default,) {final _that = this;
switch (_that) {
case _TripDto():
return $default(_that.id,_that.title,_that.description,_that.origin,_that.destination,_that.startDate,_that.endDate,_that.capacity,_that.organizerId,_that.status,_that.memberCount,_that.seatsLeft,_that.createdAt,_that.updatedAt,_that.joinRequestStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? title,  String? description,  String? origin,  String destination,  DateTime startDate,  DateTime endDate,  int capacity,  int organizerId,  String status,  int memberCount,  int seatsLeft,  DateTime? createdAt,  DateTime? updatedAt,  String? joinRequestStatus)?  $default,) {final _that = this;
switch (_that) {
case _TripDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.origin,_that.destination,_that.startDate,_that.endDate,_that.capacity,_that.organizerId,_that.status,_that.memberCount,_that.seatsLeft,_that.createdAt,_that.updatedAt,_that.joinRequestStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripDto implements TripDto {
  const _TripDto({required this.id, this.title, this.description, this.origin, required this.destination, required this.startDate, required this.endDate, required this.capacity, required this.organizerId, required this.status, required this.memberCount, required this.seatsLeft, this.createdAt, this.updatedAt, this.joinRequestStatus});
  factory _TripDto.fromJson(Map<String, dynamic> json) => _$TripDtoFromJson(json);

@override final  int id;
@override final  String? title;
@override final  String? description;
@override final  String? origin;
@override final  String destination;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override final  int capacity;
@override final  int organizerId;
@override final  String status;
@override final  int memberCount;
@override final  int seatsLeft;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;
/// Only set on Discover: `PENDING` when the viewer already asked to join.
@override final  String? joinRequestStatus;

/// Create a copy of TripDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripDtoCopyWith<_TripDto> get copyWith => __$TripDtoCopyWithImpl<_TripDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.organizerId, organizerId) || other.organizerId == organizerId)&&(identical(other.status, status) || other.status == status)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.seatsLeft, seatsLeft) || other.seatsLeft == seatsLeft)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.joinRequestStatus, joinRequestStatus) || other.joinRequestStatus == joinRequestStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,origin,destination,startDate,endDate,capacity,organizerId,status,memberCount,seatsLeft,createdAt,updatedAt,joinRequestStatus);
}

@override
String toString() {
    return 'TripDto(id: $id, title: $title, description: $description, origin: $origin, destination: $destination, startDate: $startDate, endDate: $endDate, capacity: $capacity, organizerId: $organizerId, status: $status, memberCount: $memberCount, seatsLeft: $seatsLeft, createdAt: $createdAt, updatedAt: $updatedAt, joinRequestStatus: $joinRequestStatus)';
}


}

/// @nodoc
abstract mixin class _$TripDtoCopyWith<$Res> implements $TripDtoCopyWith<$Res> {
  factory _$TripDtoCopyWith(_TripDto value, $Res Function(_TripDto) _then) = __$TripDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String? title, String? description, String? origin, String destination, DateTime startDate, DateTime endDate, int capacity, int organizerId, String status, int memberCount, int seatsLeft, DateTime? createdAt, DateTime? updatedAt, String? joinRequestStatus
});




}
/// @nodoc
class __$TripDtoCopyWithImpl<$Res>
    implements _$TripDtoCopyWith<$Res> {
  __$TripDtoCopyWithImpl(this._self, this._then);

  final _TripDto _self;
  final $Res Function(_TripDto) _then;

/// Create a copy of TripDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? description = freezed,Object? origin = freezed,Object? destination = null,Object? startDate = null,Object? endDate = null,Object? capacity = null,Object? organizerId = null,Object? status = null,Object? memberCount = null,Object? seatsLeft = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? joinRequestStatus = freezed,}) {
  return _then(_TripDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String?,destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,organizerId: null == organizerId ? _self.organizerId : organizerId // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,seatsLeft: null == seatsLeft ? _self.seatsLeft : seatsLeft // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,joinRequestStatus: freezed == joinRequestStatus ? _self.joinRequestStatus : joinRequestStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
