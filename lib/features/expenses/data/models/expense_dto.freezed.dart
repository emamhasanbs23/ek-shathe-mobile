// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExpenseParticipantDto {

 int get id; int get expenseId; int get userId; String get shareAmount; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of ExpenseParticipantDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseParticipantDtoCopyWith<ExpenseParticipantDto> get copyWith => _$ExpenseParticipantDtoCopyWithImpl<ExpenseParticipantDto>(this as ExpenseParticipantDto, _$identity);

  /// Serializes this ExpenseParticipantDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExpenseParticipantDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseParticipantDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.expenseId, _this.expenseId) || other.expenseId == _this.expenseId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.shareAmount, _this.shareAmount) || other.shareAmount == _this.shareAmount)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExpenseParticipantDto;
  return Object.hash(runtimeType,_this.id,_this.expenseId,_this.userId,_this.shareAmount,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ExpenseParticipantDto;
  return 'ExpenseParticipantDto(id: ${_this.id}, expenseId: ${_this.expenseId}, userId: ${_this.userId}, shareAmount: ${_this.shareAmount}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ExpenseParticipantDtoCopyWith<$Res>  {
  factory $ExpenseParticipantDtoCopyWith(ExpenseParticipantDto value, $Res Function(ExpenseParticipantDto) _then) = _$ExpenseParticipantDtoCopyWithImpl;
@useResult
$Res call({
 int id, int expenseId, int userId, String shareAmount, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$ExpenseParticipantDtoCopyWithImpl<$Res>
    implements $ExpenseParticipantDtoCopyWith<$Res> {
  _$ExpenseParticipantDtoCopyWithImpl(this._self, this._then);

  final ExpenseParticipantDto _self;
  final $Res Function(ExpenseParticipantDto) _then;

/// Create a copy of ExpenseParticipantDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? expenseId = null,Object? userId = null,Object? shareAmount = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(ExpenseParticipantDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,expenseId: null == expenseId ? _self.expenseId : expenseId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,shareAmount: null == shareAmount ? _self.shareAmount : shareAmount // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseParticipantDto].
extension ExpenseParticipantDtoPatterns on ExpenseParticipantDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseParticipantDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseParticipantDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseParticipantDto value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseParticipantDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseParticipantDto value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseParticipantDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int expenseId,  int userId,  String shareAmount,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseParticipantDto() when $default != null:
return $default(_that.id,_that.expenseId,_that.userId,_that.shareAmount,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int expenseId,  int userId,  String shareAmount,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ExpenseParticipantDto():
return $default(_that.id,_that.expenseId,_that.userId,_that.shareAmount,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int expenseId,  int userId,  String shareAmount,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseParticipantDto() when $default != null:
return $default(_that.id,_that.expenseId,_that.userId,_that.shareAmount,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseParticipantDto implements ExpenseParticipantDto {
  const _ExpenseParticipantDto({required this.id, required this.expenseId, required this.userId, required this.shareAmount, this.createdAt, this.updatedAt});
  factory _ExpenseParticipantDto.fromJson(Map<String, dynamic> json) => _$ExpenseParticipantDtoFromJson(json);

@override final  int id;
@override final  int expenseId;
@override final  int userId;
@override final  String shareAmount;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of ExpenseParticipantDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseParticipantDtoCopyWith<_ExpenseParticipantDto> get copyWith => __$ExpenseParticipantDtoCopyWithImpl<_ExpenseParticipantDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseParticipantDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseParticipantDto&&(identical(other.id, id) || other.id == id)&&(identical(other.expenseId, expenseId) || other.expenseId == expenseId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.shareAmount, shareAmount) || other.shareAmount == shareAmount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,expenseId,userId,shareAmount,createdAt,updatedAt);
}

@override
String toString() {
    return 'ExpenseParticipantDto(id: $id, expenseId: $expenseId, userId: $userId, shareAmount: $shareAmount, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ExpenseParticipantDtoCopyWith<$Res> implements $ExpenseParticipantDtoCopyWith<$Res> {
  factory _$ExpenseParticipantDtoCopyWith(_ExpenseParticipantDto value, $Res Function(_ExpenseParticipantDto) _then) = __$ExpenseParticipantDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, int expenseId, int userId, String shareAmount, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$ExpenseParticipantDtoCopyWithImpl<$Res>
    implements _$ExpenseParticipantDtoCopyWith<$Res> {
  __$ExpenseParticipantDtoCopyWithImpl(this._self, this._then);

  final _ExpenseParticipantDto _self;
  final $Res Function(_ExpenseParticipantDto) _then;

/// Create a copy of ExpenseParticipantDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? expenseId = null,Object? userId = null,Object? shareAmount = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_ExpenseParticipantDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,expenseId: null == expenseId ? _self.expenseId : expenseId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,shareAmount: null == shareAmount ? _self.shareAmount : shareAmount // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ExpenseDto {

 int get id; int get tripId; int get createdBy; int get paidBy; String get title; String get amount; String get type; String? get category; String get status; List<ExpenseParticipantDto> get participants; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of ExpenseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseDtoCopyWith<ExpenseDto> get copyWith => _$ExpenseDtoCopyWithImpl<ExpenseDto>(this as ExpenseDto, _$identity);

  /// Serializes this ExpenseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExpenseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy)&&(identical(other.paidBy, _this.paidBy) || other.paidBy == _this.paidBy)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.participants, _this.participants)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExpenseDto;
  return Object.hash(runtimeType,_this.id,_this.tripId,_this.createdBy,_this.paidBy,_this.title,_this.amount,_this.type,_this.category,_this.status,const DeepCollectionEquality().hash(_this.participants),_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ExpenseDto;
  return 'ExpenseDto(id: ${_this.id}, tripId: ${_this.tripId}, createdBy: ${_this.createdBy}, paidBy: ${_this.paidBy}, title: ${_this.title}, amount: ${_this.amount}, type: ${_this.type}, category: ${_this.category}, status: ${_this.status}, participants: ${_this.participants}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ExpenseDtoCopyWith<$Res>  {
  factory $ExpenseDtoCopyWith(ExpenseDto value, $Res Function(ExpenseDto) _then) = _$ExpenseDtoCopyWithImpl;
@useResult
$Res call({
 int id, int tripId, int createdBy, int paidBy, String title, String amount, String type, String? category, String status, List<ExpenseParticipantDto> participants, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$ExpenseDtoCopyWithImpl<$Res>
    implements $ExpenseDtoCopyWith<$Res> {
  _$ExpenseDtoCopyWithImpl(this._self, this._then);

  final ExpenseDto _self;
  final $Res Function(ExpenseDto) _then;

/// Create a copy of ExpenseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? createdBy = null,Object? paidBy = null,Object? title = null,Object? amount = null,Object? type = null,Object? category = freezed,Object? status = null,Object? participants = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(ExpenseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as int,paidBy: null == paidBy ? _self.paidBy : paidBy // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,participants: null == participants ? _self.participants : participants // ignore: cast_nullable_to_non_nullable
as List<ExpenseParticipantDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseDto].
extension ExpenseDtoPatterns on ExpenseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseDto value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int tripId,  int createdBy,  int paidBy,  String title,  String amount,  String type,  String? category,  String status,  List<ExpenseParticipantDto> participants,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseDto() when $default != null:
return $default(_that.id,_that.tripId,_that.createdBy,_that.paidBy,_that.title,_that.amount,_that.type,_that.category,_that.status,_that.participants,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int tripId,  int createdBy,  int paidBy,  String title,  String amount,  String type,  String? category,  String status,  List<ExpenseParticipantDto> participants,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ExpenseDto():
return $default(_that.id,_that.tripId,_that.createdBy,_that.paidBy,_that.title,_that.amount,_that.type,_that.category,_that.status,_that.participants,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int tripId,  int createdBy,  int paidBy,  String title,  String amount,  String type,  String? category,  String status,  List<ExpenseParticipantDto> participants,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseDto() when $default != null:
return $default(_that.id,_that.tripId,_that.createdBy,_that.paidBy,_that.title,_that.amount,_that.type,_that.category,_that.status,_that.participants,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseDto implements ExpenseDto {
  const _ExpenseDto({required this.id, required this.tripId, required this.createdBy, required this.paidBy, required this.title, required this.amount, required this.type, this.category, required this.status,  List<ExpenseParticipantDto> participants = const [], this.createdAt, this.updatedAt}): _participants = participants;
  factory _ExpenseDto.fromJson(Map<String, dynamic> json) => _$ExpenseDtoFromJson(json);

@override final  int id;
@override final  int tripId;
@override final  int createdBy;
@override final  int paidBy;
@override final  String title;
@override final  String amount;
@override final  String type;
@override final  String? category;
@override final  String status;
 final  List<ExpenseParticipantDto> _participants;
@override@JsonKey() List<ExpenseParticipantDto> get participants {
  if (_participants is EqualUnmodifiableListView) return _participants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_participants);
}

@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of ExpenseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseDtoCopyWith<_ExpenseDto> get copyWith => __$ExpenseDtoCopyWithImpl<_ExpenseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.paidBy, paidBy) || other.paidBy == paidBy)&&(identical(other.title, title) || other.title == title)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.type, type) || other.type == type)&&(identical(other.category, category) || other.category == category)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.participants, _participants)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tripId,createdBy,paidBy,title,amount,type,category,status,const DeepCollectionEquality().hash(_participants),createdAt,updatedAt);
}

@override
String toString() {
    return 'ExpenseDto(id: $id, tripId: $tripId, createdBy: $createdBy, paidBy: $paidBy, title: $title, amount: $amount, type: $type, category: $category, status: $status, participants: $participants, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ExpenseDtoCopyWith<$Res> implements $ExpenseDtoCopyWith<$Res> {
  factory _$ExpenseDtoCopyWith(_ExpenseDto value, $Res Function(_ExpenseDto) _then) = __$ExpenseDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, int tripId, int createdBy, int paidBy, String title, String amount, String type, String? category, String status, List<ExpenseParticipantDto> participants, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$ExpenseDtoCopyWithImpl<$Res>
    implements _$ExpenseDtoCopyWith<$Res> {
  __$ExpenseDtoCopyWithImpl(this._self, this._then);

  final _ExpenseDto _self;
  final $Res Function(_ExpenseDto) _then;

/// Create a copy of ExpenseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? createdBy = null,Object? paidBy = null,Object? title = null,Object? amount = null,Object? type = null,Object? category = freezed,Object? status = null,Object? participants = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_ExpenseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as int,paidBy: null == paidBy ? _self.paidBy : paidBy // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,participants: null == participants ? _self._participants : participants // ignore: cast_nullable_to_non_nullable
as List<ExpenseParticipantDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ExpenseAdjustmentDto {

 int get id; int get expenseId; int get tripId; int get createdBy; String get amount; String get reason; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of ExpenseAdjustmentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseAdjustmentDtoCopyWith<ExpenseAdjustmentDto> get copyWith => _$ExpenseAdjustmentDtoCopyWithImpl<ExpenseAdjustmentDto>(this as ExpenseAdjustmentDto, _$identity);

  /// Serializes this ExpenseAdjustmentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExpenseAdjustmentDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseAdjustmentDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.expenseId, _this.expenseId) || other.expenseId == _this.expenseId)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExpenseAdjustmentDto;
  return Object.hash(runtimeType,_this.id,_this.expenseId,_this.tripId,_this.createdBy,_this.amount,_this.reason,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ExpenseAdjustmentDto;
  return 'ExpenseAdjustmentDto(id: ${_this.id}, expenseId: ${_this.expenseId}, tripId: ${_this.tripId}, createdBy: ${_this.createdBy}, amount: ${_this.amount}, reason: ${_this.reason}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ExpenseAdjustmentDtoCopyWith<$Res>  {
  factory $ExpenseAdjustmentDtoCopyWith(ExpenseAdjustmentDto value, $Res Function(ExpenseAdjustmentDto) _then) = _$ExpenseAdjustmentDtoCopyWithImpl;
@useResult
$Res call({
 int id, int expenseId, int tripId, int createdBy, String amount, String reason, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$ExpenseAdjustmentDtoCopyWithImpl<$Res>
    implements $ExpenseAdjustmentDtoCopyWith<$Res> {
  _$ExpenseAdjustmentDtoCopyWithImpl(this._self, this._then);

  final ExpenseAdjustmentDto _self;
  final $Res Function(ExpenseAdjustmentDto) _then;

/// Create a copy of ExpenseAdjustmentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? expenseId = null,Object? tripId = null,Object? createdBy = null,Object? amount = null,Object? reason = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(ExpenseAdjustmentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,expenseId: null == expenseId ? _self.expenseId : expenseId // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseAdjustmentDto].
extension ExpenseAdjustmentDtoPatterns on ExpenseAdjustmentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseAdjustmentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseAdjustmentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseAdjustmentDto value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseAdjustmentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseAdjustmentDto value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseAdjustmentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int expenseId,  int tripId,  int createdBy,  String amount,  String reason,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseAdjustmentDto() when $default != null:
return $default(_that.id,_that.expenseId,_that.tripId,_that.createdBy,_that.amount,_that.reason,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int expenseId,  int tripId,  int createdBy,  String amount,  String reason,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ExpenseAdjustmentDto():
return $default(_that.id,_that.expenseId,_that.tripId,_that.createdBy,_that.amount,_that.reason,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int expenseId,  int tripId,  int createdBy,  String amount,  String reason,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseAdjustmentDto() when $default != null:
return $default(_that.id,_that.expenseId,_that.tripId,_that.createdBy,_that.amount,_that.reason,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseAdjustmentDto implements ExpenseAdjustmentDto {
  const _ExpenseAdjustmentDto({required this.id, required this.expenseId, required this.tripId, required this.createdBy, required this.amount, required this.reason, this.createdAt, this.updatedAt});
  factory _ExpenseAdjustmentDto.fromJson(Map<String, dynamic> json) => _$ExpenseAdjustmentDtoFromJson(json);

@override final  int id;
@override final  int expenseId;
@override final  int tripId;
@override final  int createdBy;
@override final  String amount;
@override final  String reason;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of ExpenseAdjustmentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseAdjustmentDtoCopyWith<_ExpenseAdjustmentDto> get copyWith => __$ExpenseAdjustmentDtoCopyWithImpl<_ExpenseAdjustmentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseAdjustmentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseAdjustmentDto&&(identical(other.id, id) || other.id == id)&&(identical(other.expenseId, expenseId) || other.expenseId == expenseId)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,expenseId,tripId,createdBy,amount,reason,createdAt,updatedAt);
}

@override
String toString() {
    return 'ExpenseAdjustmentDto(id: $id, expenseId: $expenseId, tripId: $tripId, createdBy: $createdBy, amount: $amount, reason: $reason, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ExpenseAdjustmentDtoCopyWith<$Res> implements $ExpenseAdjustmentDtoCopyWith<$Res> {
  factory _$ExpenseAdjustmentDtoCopyWith(_ExpenseAdjustmentDto value, $Res Function(_ExpenseAdjustmentDto) _then) = __$ExpenseAdjustmentDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, int expenseId, int tripId, int createdBy, String amount, String reason, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$ExpenseAdjustmentDtoCopyWithImpl<$Res>
    implements _$ExpenseAdjustmentDtoCopyWith<$Res> {
  __$ExpenseAdjustmentDtoCopyWithImpl(this._self, this._then);

  final _ExpenseAdjustmentDto _self;
  final $Res Function(_ExpenseAdjustmentDto) _then;

/// Create a copy of ExpenseAdjustmentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? expenseId = null,Object? tripId = null,Object? createdBy = null,Object? amount = null,Object? reason = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_ExpenseAdjustmentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,expenseId: null == expenseId ? _self.expenseId : expenseId // ignore: cast_nullable_to_non_nullable
as int,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as int,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$BalanceDto {

 int get userId; String get totalPaid; String get totalOwed; String get net;
/// Create a copy of BalanceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BalanceDtoCopyWith<BalanceDto> get copyWith => _$BalanceDtoCopyWithImpl<BalanceDto>(this as BalanceDto, _$identity);

  /// Serializes this BalanceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BalanceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BalanceDto&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.totalPaid, _this.totalPaid) || other.totalPaid == _this.totalPaid)&&(identical(other.totalOwed, _this.totalOwed) || other.totalOwed == _this.totalOwed)&&(identical(other.net, _this.net) || other.net == _this.net));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BalanceDto;
  return Object.hash(runtimeType,_this.userId,_this.totalPaid,_this.totalOwed,_this.net);
}

@override
String toString() {
  final _this = this as BalanceDto;
  return 'BalanceDto(userId: ${_this.userId}, totalPaid: ${_this.totalPaid}, totalOwed: ${_this.totalOwed}, net: ${_this.net})';
}


}

/// @nodoc
abstract mixin class $BalanceDtoCopyWith<$Res>  {
  factory $BalanceDtoCopyWith(BalanceDto value, $Res Function(BalanceDto) _then) = _$BalanceDtoCopyWithImpl;
@useResult
$Res call({
 int userId, String totalPaid, String totalOwed, String net
});




}
/// @nodoc
class _$BalanceDtoCopyWithImpl<$Res>
    implements $BalanceDtoCopyWith<$Res> {
  _$BalanceDtoCopyWithImpl(this._self, this._then);

  final BalanceDto _self;
  final $Res Function(BalanceDto) _then;

/// Create a copy of BalanceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? totalPaid = null,Object? totalOwed = null,Object? net = null,}) {
  return _then(BalanceDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,totalPaid: null == totalPaid ? _self.totalPaid : totalPaid // ignore: cast_nullable_to_non_nullable
as String,totalOwed: null == totalOwed ? _self.totalOwed : totalOwed // ignore: cast_nullable_to_non_nullable
as String,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BalanceDto].
extension BalanceDtoPatterns on BalanceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BalanceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BalanceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BalanceDto value)  $default,){
final _that = this;
switch (_that) {
case _BalanceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BalanceDto value)?  $default,){
final _that = this;
switch (_that) {
case _BalanceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userId,  String totalPaid,  String totalOwed,  String net)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BalanceDto() when $default != null:
return $default(_that.userId,_that.totalPaid,_that.totalOwed,_that.net);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userId,  String totalPaid,  String totalOwed,  String net)  $default,) {final _that = this;
switch (_that) {
case _BalanceDto():
return $default(_that.userId,_that.totalPaid,_that.totalOwed,_that.net);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userId,  String totalPaid,  String totalOwed,  String net)?  $default,) {final _that = this;
switch (_that) {
case _BalanceDto() when $default != null:
return $default(_that.userId,_that.totalPaid,_that.totalOwed,_that.net);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BalanceDto implements BalanceDto {
  const _BalanceDto({required this.userId, required this.totalPaid, required this.totalOwed, required this.net});
  factory _BalanceDto.fromJson(Map<String, dynamic> json) => _$BalanceDtoFromJson(json);

@override final  int userId;
@override final  String totalPaid;
@override final  String totalOwed;
@override final  String net;

/// Create a copy of BalanceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BalanceDtoCopyWith<_BalanceDto> get copyWith => __$BalanceDtoCopyWithImpl<_BalanceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BalanceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BalanceDto&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.totalPaid, totalPaid) || other.totalPaid == totalPaid)&&(identical(other.totalOwed, totalOwed) || other.totalOwed == totalOwed)&&(identical(other.net, net) || other.net == net));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,totalPaid,totalOwed,net);
}

@override
String toString() {
    return 'BalanceDto(userId: $userId, totalPaid: $totalPaid, totalOwed: $totalOwed, net: $net)';
}


}

/// @nodoc
abstract mixin class _$BalanceDtoCopyWith<$Res> implements $BalanceDtoCopyWith<$Res> {
  factory _$BalanceDtoCopyWith(_BalanceDto value, $Res Function(_BalanceDto) _then) = __$BalanceDtoCopyWithImpl;
@override @useResult
$Res call({
 int userId, String totalPaid, String totalOwed, String net
});




}
/// @nodoc
class __$BalanceDtoCopyWithImpl<$Res>
    implements _$BalanceDtoCopyWith<$Res> {
  __$BalanceDtoCopyWithImpl(this._self, this._then);

  final _BalanceDto _self;
  final $Res Function(_BalanceDto) _then;

/// Create a copy of BalanceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? totalPaid = null,Object? totalOwed = null,Object? net = null,}) {
  return _then(_BalanceDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,totalPaid: null == totalPaid ? _self.totalPaid : totalPaid // ignore: cast_nullable_to_non_nullable
as String,totalOwed: null == totalOwed ? _self.totalOwed : totalOwed // ignore: cast_nullable_to_non_nullable
as String,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
