// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settlement_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettlementPaymentDto {

 int get id; int get settlementId; String get amount; String get status; String? get proofUrl; DateTime? get markedPaidAt; DateTime? get confirmedAt; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of SettlementPaymentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettlementPaymentDtoCopyWith<SettlementPaymentDto> get copyWith => _$SettlementPaymentDtoCopyWithImpl<SettlementPaymentDto>(this as SettlementPaymentDto, _$identity);

  /// Serializes this SettlementPaymentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SettlementPaymentDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettlementPaymentDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.settlementId, _this.settlementId) || other.settlementId == _this.settlementId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.proofUrl, _this.proofUrl) || other.proofUrl == _this.proofUrl)&&(identical(other.markedPaidAt, _this.markedPaidAt) || other.markedPaidAt == _this.markedPaidAt)&&(identical(other.confirmedAt, _this.confirmedAt) || other.confirmedAt == _this.confirmedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SettlementPaymentDto;
  return Object.hash(runtimeType,_this.id,_this.settlementId,_this.amount,_this.status,_this.proofUrl,_this.markedPaidAt,_this.confirmedAt,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as SettlementPaymentDto;
  return 'SettlementPaymentDto(id: ${_this.id}, settlementId: ${_this.settlementId}, amount: ${_this.amount}, status: ${_this.status}, proofUrl: ${_this.proofUrl}, markedPaidAt: ${_this.markedPaidAt}, confirmedAt: ${_this.confirmedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $SettlementPaymentDtoCopyWith<$Res>  {
  factory $SettlementPaymentDtoCopyWith(SettlementPaymentDto value, $Res Function(SettlementPaymentDto) _then) = _$SettlementPaymentDtoCopyWithImpl;
@useResult
$Res call({
 int id, int settlementId, String amount, String status, String? proofUrl, DateTime? markedPaidAt, DateTime? confirmedAt, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$SettlementPaymentDtoCopyWithImpl<$Res>
    implements $SettlementPaymentDtoCopyWith<$Res> {
  _$SettlementPaymentDtoCopyWithImpl(this._self, this._then);

  final SettlementPaymentDto _self;
  final $Res Function(SettlementPaymentDto) _then;

/// Create a copy of SettlementPaymentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? settlementId = null,Object? amount = null,Object? status = null,Object? proofUrl = freezed,Object? markedPaidAt = freezed,Object? confirmedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(SettlementPaymentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,settlementId: null == settlementId ? _self.settlementId : settlementId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,proofUrl: freezed == proofUrl ? _self.proofUrl : proofUrl // ignore: cast_nullable_to_non_nullable
as String?,markedPaidAt: freezed == markedPaidAt ? _self.markedPaidAt : markedPaidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SettlementPaymentDto].
extension SettlementPaymentDtoPatterns on SettlementPaymentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettlementPaymentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettlementPaymentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettlementPaymentDto value)  $default,){
final _that = this;
switch (_that) {
case _SettlementPaymentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettlementPaymentDto value)?  $default,){
final _that = this;
switch (_that) {
case _SettlementPaymentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int settlementId,  String amount,  String status,  String? proofUrl,  DateTime? markedPaidAt,  DateTime? confirmedAt,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettlementPaymentDto() when $default != null:
return $default(_that.id,_that.settlementId,_that.amount,_that.status,_that.proofUrl,_that.markedPaidAt,_that.confirmedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int settlementId,  String amount,  String status,  String? proofUrl,  DateTime? markedPaidAt,  DateTime? confirmedAt,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SettlementPaymentDto():
return $default(_that.id,_that.settlementId,_that.amount,_that.status,_that.proofUrl,_that.markedPaidAt,_that.confirmedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int settlementId,  String amount,  String status,  String? proofUrl,  DateTime? markedPaidAt,  DateTime? confirmedAt,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SettlementPaymentDto() when $default != null:
return $default(_that.id,_that.settlementId,_that.amount,_that.status,_that.proofUrl,_that.markedPaidAt,_that.confirmedAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettlementPaymentDto implements SettlementPaymentDto {
  const _SettlementPaymentDto({required this.id, required this.settlementId, required this.amount, required this.status, this.proofUrl, this.markedPaidAt, this.confirmedAt, this.createdAt, this.updatedAt});
  factory _SettlementPaymentDto.fromJson(Map<String, dynamic> json) => _$SettlementPaymentDtoFromJson(json);

@override final  int id;
@override final  int settlementId;
@override final  String amount;
@override final  String status;
@override final  String? proofUrl;
@override final  DateTime? markedPaidAt;
@override final  DateTime? confirmedAt;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of SettlementPaymentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettlementPaymentDtoCopyWith<_SettlementPaymentDto> get copyWith => __$SettlementPaymentDtoCopyWithImpl<_SettlementPaymentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettlementPaymentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettlementPaymentDto&&(identical(other.id, id) || other.id == id)&&(identical(other.settlementId, settlementId) || other.settlementId == settlementId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.proofUrl, proofUrl) || other.proofUrl == proofUrl)&&(identical(other.markedPaidAt, markedPaidAt) || other.markedPaidAt == markedPaidAt)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,settlementId,amount,status,proofUrl,markedPaidAt,confirmedAt,createdAt,updatedAt);
}

@override
String toString() {
    return 'SettlementPaymentDto(id: $id, settlementId: $settlementId, amount: $amount, status: $status, proofUrl: $proofUrl, markedPaidAt: $markedPaidAt, confirmedAt: $confirmedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SettlementPaymentDtoCopyWith<$Res> implements $SettlementPaymentDtoCopyWith<$Res> {
  factory _$SettlementPaymentDtoCopyWith(_SettlementPaymentDto value, $Res Function(_SettlementPaymentDto) _then) = __$SettlementPaymentDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, int settlementId, String amount, String status, String? proofUrl, DateTime? markedPaidAt, DateTime? confirmedAt, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$SettlementPaymentDtoCopyWithImpl<$Res>
    implements _$SettlementPaymentDtoCopyWith<$Res> {
  __$SettlementPaymentDtoCopyWithImpl(this._self, this._then);

  final _SettlementPaymentDto _self;
  final $Res Function(_SettlementPaymentDto) _then;

/// Create a copy of SettlementPaymentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? settlementId = null,Object? amount = null,Object? status = null,Object? proofUrl = freezed,Object? markedPaidAt = freezed,Object? confirmedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_SettlementPaymentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,settlementId: null == settlementId ? _self.settlementId : settlementId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,proofUrl: freezed == proofUrl ? _self.proofUrl : proofUrl // ignore: cast_nullable_to_non_nullable
as String?,markedPaidAt: freezed == markedPaidAt ? _self.markedPaidAt : markedPaidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$SettlementDto {

 int get id; int get snapshotId; int get tripId; int get fromUserId; int get toUserId; String get amount; SettlementPaymentDto? get payment; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of SettlementDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettlementDtoCopyWith<SettlementDto> get copyWith => _$SettlementDtoCopyWithImpl<SettlementDto>(this as SettlementDto, _$identity);

  /// Serializes this SettlementDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SettlementDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettlementDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.snapshotId, _this.snapshotId) || other.snapshotId == _this.snapshotId)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.fromUserId, _this.fromUserId) || other.fromUserId == _this.fromUserId)&&(identical(other.toUserId, _this.toUserId) || other.toUserId == _this.toUserId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.payment, _this.payment) || other.payment == _this.payment)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SettlementDto;
  return Object.hash(runtimeType,_this.id,_this.snapshotId,_this.tripId,_this.fromUserId,_this.toUserId,_this.amount,_this.payment,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as SettlementDto;
  return 'SettlementDto(id: ${_this.id}, snapshotId: ${_this.snapshotId}, tripId: ${_this.tripId}, fromUserId: ${_this.fromUserId}, toUserId: ${_this.toUserId}, amount: ${_this.amount}, payment: ${_this.payment}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $SettlementDtoCopyWith<$Res>  {
  factory $SettlementDtoCopyWith(SettlementDto value, $Res Function(SettlementDto) _then) = _$SettlementDtoCopyWithImpl;
@useResult
$Res call({
 int id, int snapshotId, int tripId, int fromUserId, int toUserId, String amount, SettlementPaymentDto? payment, DateTime? createdAt, DateTime? updatedAt
});


$SettlementPaymentDtoCopyWith<$Res>? get payment;

}
/// @nodoc
class _$SettlementDtoCopyWithImpl<$Res>
    implements $SettlementDtoCopyWith<$Res> {
  _$SettlementDtoCopyWithImpl(this._self, this._then);

  final SettlementDto _self;
  final $Res Function(SettlementDto) _then;

/// Create a copy of SettlementDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? snapshotId = null,Object? tripId = null,Object? fromUserId = null,Object? toUserId = null,Object? amount = null,Object? payment = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(SettlementDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,snapshotId: null == snapshotId ? _self.snapshotId : snapshotId // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,fromUserId: null == fromUserId ? _self.fromUserId : fromUserId // ignore: cast_nullable_to_non_nullable
as int,toUserId: null == toUserId ? _self.toUserId : toUserId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,payment: freezed == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as SettlementPaymentDto?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of SettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SettlementPaymentDtoCopyWith<$Res>? get payment {
    if (_self.payment == null) {
    return null;
  }

  return $SettlementPaymentDtoCopyWith<$Res>(_self.payment!, (value) {
    return _then(_self.copyWith(payment: value));
  });
}
}


/// Adds pattern-matching-related methods to [SettlementDto].
extension SettlementDtoPatterns on SettlementDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettlementDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettlementDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettlementDto value)  $default,){
final _that = this;
switch (_that) {
case _SettlementDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettlementDto value)?  $default,){
final _that = this;
switch (_that) {
case _SettlementDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int snapshotId,  int tripId,  int fromUserId,  int toUserId,  String amount,  SettlementPaymentDto? payment,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettlementDto() when $default != null:
return $default(_that.id,_that.snapshotId,_that.tripId,_that.fromUserId,_that.toUserId,_that.amount,_that.payment,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int snapshotId,  int tripId,  int fromUserId,  int toUserId,  String amount,  SettlementPaymentDto? payment,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SettlementDto():
return $default(_that.id,_that.snapshotId,_that.tripId,_that.fromUserId,_that.toUserId,_that.amount,_that.payment,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int snapshotId,  int tripId,  int fromUserId,  int toUserId,  String amount,  SettlementPaymentDto? payment,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SettlementDto() when $default != null:
return $default(_that.id,_that.snapshotId,_that.tripId,_that.fromUserId,_that.toUserId,_that.amount,_that.payment,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettlementDto implements SettlementDto {
  const _SettlementDto({required this.id, required this.snapshotId, required this.tripId, required this.fromUserId, required this.toUserId, required this.amount, this.payment, this.createdAt, this.updatedAt});
  factory _SettlementDto.fromJson(Map<String, dynamic> json) => _$SettlementDtoFromJson(json);

@override final  int id;
@override final  int snapshotId;
@override final  int tripId;
@override final  int fromUserId;
@override final  int toUserId;
@override final  String amount;
@override final  SettlementPaymentDto? payment;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of SettlementDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettlementDtoCopyWith<_SettlementDto> get copyWith => __$SettlementDtoCopyWithImpl<_SettlementDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettlementDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettlementDto&&(identical(other.id, id) || other.id == id)&&(identical(other.snapshotId, snapshotId) || other.snapshotId == snapshotId)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.fromUserId, fromUserId) || other.fromUserId == fromUserId)&&(identical(other.toUserId, toUserId) || other.toUserId == toUserId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.payment, payment) || other.payment == payment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,snapshotId,tripId,fromUserId,toUserId,amount,payment,createdAt,updatedAt);
}

@override
String toString() {
    return 'SettlementDto(id: $id, snapshotId: $snapshotId, tripId: $tripId, fromUserId: $fromUserId, toUserId: $toUserId, amount: $amount, payment: $payment, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SettlementDtoCopyWith<$Res> implements $SettlementDtoCopyWith<$Res> {
  factory _$SettlementDtoCopyWith(_SettlementDto value, $Res Function(_SettlementDto) _then) = __$SettlementDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, int snapshotId, int tripId, int fromUserId, int toUserId, String amount, SettlementPaymentDto? payment, DateTime? createdAt, DateTime? updatedAt
});


@override $SettlementPaymentDtoCopyWith<$Res>? get payment;

}
/// @nodoc
class __$SettlementDtoCopyWithImpl<$Res>
    implements _$SettlementDtoCopyWith<$Res> {
  __$SettlementDtoCopyWithImpl(this._self, this._then);

  final _SettlementDto _self;
  final $Res Function(_SettlementDto) _then;

/// Create a copy of SettlementDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? snapshotId = null,Object? tripId = null,Object? fromUserId = null,Object? toUserId = null,Object? amount = null,Object? payment = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_SettlementDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,snapshotId: null == snapshotId ? _self.snapshotId : snapshotId // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,fromUserId: null == fromUserId ? _self.fromUserId : fromUserId // ignore: cast_nullable_to_non_nullable
as int,toUserId: null == toUserId ? _self.toUserId : toUserId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,payment: freezed == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as SettlementPaymentDto?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of SettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SettlementPaymentDtoCopyWith<$Res>? get payment {
    if (_self.payment == null) {
    return null;
  }

  return $SettlementPaymentDtoCopyWith<$Res>(_self.payment!, (value) {
    return _then(_self.copyWith(payment: value));
  });
}
}


/// @nodoc
mixin _$SettlementSnapshotDto {

 int get id; int get tripId; int get generatedBy; String get status; List<BalanceDto> get balances; DateTime get generatedAt; List<SettlementDto> get settlements; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of SettlementSnapshotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettlementSnapshotDtoCopyWith<SettlementSnapshotDto> get copyWith => _$SettlementSnapshotDtoCopyWithImpl<SettlementSnapshotDto>(this as SettlementSnapshotDto, _$identity);

  /// Serializes this SettlementSnapshotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SettlementSnapshotDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettlementSnapshotDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.generatedBy, _this.generatedBy) || other.generatedBy == _this.generatedBy)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.balances, _this.balances)&&(identical(other.generatedAt, _this.generatedAt) || other.generatedAt == _this.generatedAt)&&const DeepCollectionEquality().equals(other.settlements, _this.settlements)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SettlementSnapshotDto;
  return Object.hash(runtimeType,_this.id,_this.tripId,_this.generatedBy,_this.status,const DeepCollectionEquality().hash(_this.balances),_this.generatedAt,const DeepCollectionEquality().hash(_this.settlements),_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as SettlementSnapshotDto;
  return 'SettlementSnapshotDto(id: ${_this.id}, tripId: ${_this.tripId}, generatedBy: ${_this.generatedBy}, status: ${_this.status}, balances: ${_this.balances}, generatedAt: ${_this.generatedAt}, settlements: ${_this.settlements}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $SettlementSnapshotDtoCopyWith<$Res>  {
  factory $SettlementSnapshotDtoCopyWith(SettlementSnapshotDto value, $Res Function(SettlementSnapshotDto) _then) = _$SettlementSnapshotDtoCopyWithImpl;
@useResult
$Res call({
 int id, int tripId, int generatedBy, String status, List<BalanceDto> balances, DateTime generatedAt, List<SettlementDto> settlements, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$SettlementSnapshotDtoCopyWithImpl<$Res>
    implements $SettlementSnapshotDtoCopyWith<$Res> {
  _$SettlementSnapshotDtoCopyWithImpl(this._self, this._then);

  final SettlementSnapshotDto _self;
  final $Res Function(SettlementSnapshotDto) _then;

/// Create a copy of SettlementSnapshotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? generatedBy = null,Object? status = null,Object? balances = null,Object? generatedAt = null,Object? settlements = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(SettlementSnapshotDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,generatedBy: null == generatedBy ? _self.generatedBy : generatedBy // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,balances: null == balances ? _self.balances : balances // ignore: cast_nullable_to_non_nullable
as List<BalanceDto>,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,settlements: null == settlements ? _self.settlements : settlements // ignore: cast_nullable_to_non_nullable
as List<SettlementDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SettlementSnapshotDto].
extension SettlementSnapshotDtoPatterns on SettlementSnapshotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettlementSnapshotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettlementSnapshotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettlementSnapshotDto value)  $default,){
final _that = this;
switch (_that) {
case _SettlementSnapshotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettlementSnapshotDto value)?  $default,){
final _that = this;
switch (_that) {
case _SettlementSnapshotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int tripId,  int generatedBy,  String status,  List<BalanceDto> balances,  DateTime generatedAt,  List<SettlementDto> settlements,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettlementSnapshotDto() when $default != null:
return $default(_that.id,_that.tripId,_that.generatedBy,_that.status,_that.balances,_that.generatedAt,_that.settlements,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int tripId,  int generatedBy,  String status,  List<BalanceDto> balances,  DateTime generatedAt,  List<SettlementDto> settlements,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SettlementSnapshotDto():
return $default(_that.id,_that.tripId,_that.generatedBy,_that.status,_that.balances,_that.generatedAt,_that.settlements,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int tripId,  int generatedBy,  String status,  List<BalanceDto> balances,  DateTime generatedAt,  List<SettlementDto> settlements,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SettlementSnapshotDto() when $default != null:
return $default(_that.id,_that.tripId,_that.generatedBy,_that.status,_that.balances,_that.generatedAt,_that.settlements,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettlementSnapshotDto implements SettlementSnapshotDto {
  const _SettlementSnapshotDto({required this.id, required this.tripId, required this.generatedBy, required this.status,  List<BalanceDto> balances = const [], required this.generatedAt,  List<SettlementDto> settlements = const [], this.createdAt, this.updatedAt}): _balances = balances,_settlements = settlements;
  factory _SettlementSnapshotDto.fromJson(Map<String, dynamic> json) => _$SettlementSnapshotDtoFromJson(json);

@override final  int id;
@override final  int tripId;
@override final  int generatedBy;
@override final  String status;
 final  List<BalanceDto> _balances;
@override@JsonKey() List<BalanceDto> get balances {
  if (_balances is EqualUnmodifiableListView) return _balances;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_balances);
}

@override final  DateTime generatedAt;
 final  List<SettlementDto> _settlements;
@override@JsonKey() List<SettlementDto> get settlements {
  if (_settlements is EqualUnmodifiableListView) return _settlements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_settlements);
}

@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of SettlementSnapshotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettlementSnapshotDtoCopyWith<_SettlementSnapshotDto> get copyWith => __$SettlementSnapshotDtoCopyWithImpl<_SettlementSnapshotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettlementSnapshotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettlementSnapshotDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.generatedBy, generatedBy) || other.generatedBy == generatedBy)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.balances, _balances)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt)&&const DeepCollectionEquality().equals(other.settlements, _settlements)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tripId,generatedBy,status,const DeepCollectionEquality().hash(_balances),generatedAt,const DeepCollectionEquality().hash(_settlements),createdAt,updatedAt);
}

@override
String toString() {
    return 'SettlementSnapshotDto(id: $id, tripId: $tripId, generatedBy: $generatedBy, status: $status, balances: $balances, generatedAt: $generatedAt, settlements: $settlements, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SettlementSnapshotDtoCopyWith<$Res> implements $SettlementSnapshotDtoCopyWith<$Res> {
  factory _$SettlementSnapshotDtoCopyWith(_SettlementSnapshotDto value, $Res Function(_SettlementSnapshotDto) _then) = __$SettlementSnapshotDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, int tripId, int generatedBy, String status, List<BalanceDto> balances, DateTime generatedAt, List<SettlementDto> settlements, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$SettlementSnapshotDtoCopyWithImpl<$Res>
    implements _$SettlementSnapshotDtoCopyWith<$Res> {
  __$SettlementSnapshotDtoCopyWithImpl(this._self, this._then);

  final _SettlementSnapshotDto _self;
  final $Res Function(_SettlementSnapshotDto) _then;

/// Create a copy of SettlementSnapshotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? generatedBy = null,Object? status = null,Object? balances = null,Object? generatedAt = null,Object? settlements = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_SettlementSnapshotDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,generatedBy: null == generatedBy ? _self.generatedBy : generatedBy // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,balances: null == balances ? _self._balances : balances // ignore: cast_nullable_to_non_nullable
as List<BalanceDto>,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,settlements: null == settlements ? _self._settlements : settlements // ignore: cast_nullable_to_non_nullable
as List<SettlementDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ProofUploadUrlRequest {

 String get contentType;
/// Create a copy of ProofUploadUrlRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProofUploadUrlRequestCopyWith<ProofUploadUrlRequest> get copyWith => _$ProofUploadUrlRequestCopyWithImpl<ProofUploadUrlRequest>(this as ProofUploadUrlRequest, _$identity);

  /// Serializes this ProofUploadUrlRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProofUploadUrlRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProofUploadUrlRequest&&(identical(other.contentType, _this.contentType) || other.contentType == _this.contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProofUploadUrlRequest;
  return Object.hash(runtimeType,_this.contentType);
}

@override
String toString() {
  final _this = this as ProofUploadUrlRequest;
  return 'ProofUploadUrlRequest(contentType: ${_this.contentType})';
}


}

/// @nodoc
abstract mixin class $ProofUploadUrlRequestCopyWith<$Res>  {
  factory $ProofUploadUrlRequestCopyWith(ProofUploadUrlRequest value, $Res Function(ProofUploadUrlRequest) _then) = _$ProofUploadUrlRequestCopyWithImpl;
@useResult
$Res call({
 String contentType
});




}
/// @nodoc
class _$ProofUploadUrlRequestCopyWithImpl<$Res>
    implements $ProofUploadUrlRequestCopyWith<$Res> {
  _$ProofUploadUrlRequestCopyWithImpl(this._self, this._then);

  final ProofUploadUrlRequest _self;
  final $Res Function(ProofUploadUrlRequest) _then;

/// Create a copy of ProofUploadUrlRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contentType = null,}) {
  return _then(ProofUploadUrlRequest(
contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProofUploadUrlRequest].
extension ProofUploadUrlRequestPatterns on ProofUploadUrlRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProofUploadUrlRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProofUploadUrlRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProofUploadUrlRequest value)  $default,){
final _that = this;
switch (_that) {
case _ProofUploadUrlRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProofUploadUrlRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ProofUploadUrlRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String contentType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProofUploadUrlRequest() when $default != null:
return $default(_that.contentType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String contentType)  $default,) {final _that = this;
switch (_that) {
case _ProofUploadUrlRequest():
return $default(_that.contentType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String contentType)?  $default,) {final _that = this;
switch (_that) {
case _ProofUploadUrlRequest() when $default != null:
return $default(_that.contentType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProofUploadUrlRequest implements ProofUploadUrlRequest {
  const _ProofUploadUrlRequest({required this.contentType});
  factory _ProofUploadUrlRequest.fromJson(Map<String, dynamic> json) => _$ProofUploadUrlRequestFromJson(json);

@override final  String contentType;

/// Create a copy of ProofUploadUrlRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProofUploadUrlRequestCopyWith<_ProofUploadUrlRequest> get copyWith => __$ProofUploadUrlRequestCopyWithImpl<_ProofUploadUrlRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProofUploadUrlRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProofUploadUrlRequest&&(identical(other.contentType, contentType) || other.contentType == contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,contentType);
}

@override
String toString() {
    return 'ProofUploadUrlRequest(contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$ProofUploadUrlRequestCopyWith<$Res> implements $ProofUploadUrlRequestCopyWith<$Res> {
  factory _$ProofUploadUrlRequestCopyWith(_ProofUploadUrlRequest value, $Res Function(_ProofUploadUrlRequest) _then) = __$ProofUploadUrlRequestCopyWithImpl;
@override @useResult
$Res call({
 String contentType
});




}
/// @nodoc
class __$ProofUploadUrlRequestCopyWithImpl<$Res>
    implements _$ProofUploadUrlRequestCopyWith<$Res> {
  __$ProofUploadUrlRequestCopyWithImpl(this._self, this._then);

  final _ProofUploadUrlRequest _self;
  final $Res Function(_ProofUploadUrlRequest) _then;

/// Create a copy of ProofUploadUrlRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contentType = null,}) {
  return _then(_ProofUploadUrlRequest(
contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ProofUploadUrlDto {

 String get uploadUrl; String get objectKey; String get publicUrl; int get expiresIn;
/// Create a copy of ProofUploadUrlDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProofUploadUrlDtoCopyWith<ProofUploadUrlDto> get copyWith => _$ProofUploadUrlDtoCopyWithImpl<ProofUploadUrlDto>(this as ProofUploadUrlDto, _$identity);

  /// Serializes this ProofUploadUrlDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProofUploadUrlDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProofUploadUrlDto&&(identical(other.uploadUrl, _this.uploadUrl) || other.uploadUrl == _this.uploadUrl)&&(identical(other.objectKey, _this.objectKey) || other.objectKey == _this.objectKey)&&(identical(other.publicUrl, _this.publicUrl) || other.publicUrl == _this.publicUrl)&&(identical(other.expiresIn, _this.expiresIn) || other.expiresIn == _this.expiresIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProofUploadUrlDto;
  return Object.hash(runtimeType,_this.uploadUrl,_this.objectKey,_this.publicUrl,_this.expiresIn);
}

@override
String toString() {
  final _this = this as ProofUploadUrlDto;
  return 'ProofUploadUrlDto(uploadUrl: ${_this.uploadUrl}, objectKey: ${_this.objectKey}, publicUrl: ${_this.publicUrl}, expiresIn: ${_this.expiresIn})';
}


}

/// @nodoc
abstract mixin class $ProofUploadUrlDtoCopyWith<$Res>  {
  factory $ProofUploadUrlDtoCopyWith(ProofUploadUrlDto value, $Res Function(ProofUploadUrlDto) _then) = _$ProofUploadUrlDtoCopyWithImpl;
@useResult
$Res call({
 String uploadUrl, String objectKey, String publicUrl, int expiresIn
});




}
/// @nodoc
class _$ProofUploadUrlDtoCopyWithImpl<$Res>
    implements $ProofUploadUrlDtoCopyWith<$Res> {
  _$ProofUploadUrlDtoCopyWithImpl(this._self, this._then);

  final ProofUploadUrlDto _self;
  final $Res Function(ProofUploadUrlDto) _then;

/// Create a copy of ProofUploadUrlDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uploadUrl = null,Object? objectKey = null,Object? publicUrl = null,Object? expiresIn = null,}) {
  return _then(ProofUploadUrlDto(
uploadUrl: null == uploadUrl ? _self.uploadUrl : uploadUrl // ignore: cast_nullable_to_non_nullable
as String,objectKey: null == objectKey ? _self.objectKey : objectKey // ignore: cast_nullable_to_non_nullable
as String,publicUrl: null == publicUrl ? _self.publicUrl : publicUrl // ignore: cast_nullable_to_non_nullable
as String,expiresIn: null == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProofUploadUrlDto].
extension ProofUploadUrlDtoPatterns on ProofUploadUrlDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProofUploadUrlDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProofUploadUrlDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProofUploadUrlDto value)  $default,){
final _that = this;
switch (_that) {
case _ProofUploadUrlDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProofUploadUrlDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProofUploadUrlDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uploadUrl,  String objectKey,  String publicUrl,  int expiresIn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProofUploadUrlDto() when $default != null:
return $default(_that.uploadUrl,_that.objectKey,_that.publicUrl,_that.expiresIn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uploadUrl,  String objectKey,  String publicUrl,  int expiresIn)  $default,) {final _that = this;
switch (_that) {
case _ProofUploadUrlDto():
return $default(_that.uploadUrl,_that.objectKey,_that.publicUrl,_that.expiresIn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uploadUrl,  String objectKey,  String publicUrl,  int expiresIn)?  $default,) {final _that = this;
switch (_that) {
case _ProofUploadUrlDto() when $default != null:
return $default(_that.uploadUrl,_that.objectKey,_that.publicUrl,_that.expiresIn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProofUploadUrlDto implements ProofUploadUrlDto {
  const _ProofUploadUrlDto({required this.uploadUrl, required this.objectKey, required this.publicUrl, required this.expiresIn});
  factory _ProofUploadUrlDto.fromJson(Map<String, dynamic> json) => _$ProofUploadUrlDtoFromJson(json);

@override final  String uploadUrl;
@override final  String objectKey;
@override final  String publicUrl;
@override final  int expiresIn;

/// Create a copy of ProofUploadUrlDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProofUploadUrlDtoCopyWith<_ProofUploadUrlDto> get copyWith => __$ProofUploadUrlDtoCopyWithImpl<_ProofUploadUrlDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProofUploadUrlDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProofUploadUrlDto&&(identical(other.uploadUrl, uploadUrl) || other.uploadUrl == uploadUrl)&&(identical(other.objectKey, objectKey) || other.objectKey == objectKey)&&(identical(other.publicUrl, publicUrl) || other.publicUrl == publicUrl)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uploadUrl,objectKey,publicUrl,expiresIn);
}

@override
String toString() {
    return 'ProofUploadUrlDto(uploadUrl: $uploadUrl, objectKey: $objectKey, publicUrl: $publicUrl, expiresIn: $expiresIn)';
}


}

/// @nodoc
abstract mixin class _$ProofUploadUrlDtoCopyWith<$Res> implements $ProofUploadUrlDtoCopyWith<$Res> {
  factory _$ProofUploadUrlDtoCopyWith(_ProofUploadUrlDto value, $Res Function(_ProofUploadUrlDto) _then) = __$ProofUploadUrlDtoCopyWithImpl;
@override @useResult
$Res call({
 String uploadUrl, String objectKey, String publicUrl, int expiresIn
});




}
/// @nodoc
class __$ProofUploadUrlDtoCopyWithImpl<$Res>
    implements _$ProofUploadUrlDtoCopyWith<$Res> {
  __$ProofUploadUrlDtoCopyWithImpl(this._self, this._then);

  final _ProofUploadUrlDto _self;
  final $Res Function(_ProofUploadUrlDto) _then;

/// Create a copy of ProofUploadUrlDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uploadUrl = null,Object? objectKey = null,Object? publicUrl = null,Object? expiresIn = null,}) {
  return _then(_ProofUploadUrlDto(
uploadUrl: null == uploadUrl ? _self.uploadUrl : uploadUrl // ignore: cast_nullable_to_non_nullable
as String,objectKey: null == objectKey ? _self.objectKey : objectKey // ignore: cast_nullable_to_non_nullable
as String,publicUrl: null == publicUrl ? _self.publicUrl : publicUrl // ignore: cast_nullable_to_non_nullable
as String,expiresIn: null == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MarkPaidRequest {

 String? get proofObjectKey;
/// Create a copy of MarkPaidRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkPaidRequestCopyWith<MarkPaidRequest> get copyWith => _$MarkPaidRequestCopyWithImpl<MarkPaidRequest>(this as MarkPaidRequest, _$identity);

  /// Serializes this MarkPaidRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkPaidRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkPaidRequest&&(identical(other.proofObjectKey, _this.proofObjectKey) || other.proofObjectKey == _this.proofObjectKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkPaidRequest;
  return Object.hash(runtimeType,_this.proofObjectKey);
}

@override
String toString() {
  final _this = this as MarkPaidRequest;
  return 'MarkPaidRequest(proofObjectKey: ${_this.proofObjectKey})';
}


}

/// @nodoc
abstract mixin class $MarkPaidRequestCopyWith<$Res>  {
  factory $MarkPaidRequestCopyWith(MarkPaidRequest value, $Res Function(MarkPaidRequest) _then) = _$MarkPaidRequestCopyWithImpl;
@useResult
$Res call({
 String? proofObjectKey
});




}
/// @nodoc
class _$MarkPaidRequestCopyWithImpl<$Res>
    implements $MarkPaidRequestCopyWith<$Res> {
  _$MarkPaidRequestCopyWithImpl(this._self, this._then);

  final MarkPaidRequest _self;
  final $Res Function(MarkPaidRequest) _then;

/// Create a copy of MarkPaidRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? proofObjectKey = freezed,}) {
  return _then(MarkPaidRequest(
proofObjectKey: freezed == proofObjectKey ? _self.proofObjectKey : proofObjectKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkPaidRequest].
extension MarkPaidRequestPatterns on MarkPaidRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkPaidRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkPaidRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkPaidRequest value)  $default,){
final _that = this;
switch (_that) {
case _MarkPaidRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkPaidRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MarkPaidRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? proofObjectKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkPaidRequest() when $default != null:
return $default(_that.proofObjectKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? proofObjectKey)  $default,) {final _that = this;
switch (_that) {
case _MarkPaidRequest():
return $default(_that.proofObjectKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? proofObjectKey)?  $default,) {final _that = this;
switch (_that) {
case _MarkPaidRequest() when $default != null:
return $default(_that.proofObjectKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkPaidRequest implements MarkPaidRequest {
  const _MarkPaidRequest({this.proofObjectKey});
  factory _MarkPaidRequest.fromJson(Map<String, dynamic> json) => _$MarkPaidRequestFromJson(json);

@override final  String? proofObjectKey;

/// Create a copy of MarkPaidRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkPaidRequestCopyWith<_MarkPaidRequest> get copyWith => __$MarkPaidRequestCopyWithImpl<_MarkPaidRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkPaidRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkPaidRequest&&(identical(other.proofObjectKey, proofObjectKey) || other.proofObjectKey == proofObjectKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,proofObjectKey);
}

@override
String toString() {
    return 'MarkPaidRequest(proofObjectKey: $proofObjectKey)';
}


}

/// @nodoc
abstract mixin class _$MarkPaidRequestCopyWith<$Res> implements $MarkPaidRequestCopyWith<$Res> {
  factory _$MarkPaidRequestCopyWith(_MarkPaidRequest value, $Res Function(_MarkPaidRequest) _then) = __$MarkPaidRequestCopyWithImpl;
@override @useResult
$Res call({
 String? proofObjectKey
});




}
/// @nodoc
class __$MarkPaidRequestCopyWithImpl<$Res>
    implements _$MarkPaidRequestCopyWith<$Res> {
  __$MarkPaidRequestCopyWithImpl(this._self, this._then);

  final _MarkPaidRequest _self;
  final $Res Function(_MarkPaidRequest) _then;

/// Create a copy of MarkPaidRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? proofObjectKey = freezed,}) {
  return _then(_MarkPaidRequest(
proofObjectKey: freezed == proofObjectKey ? _self.proofObjectKey : proofObjectKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
