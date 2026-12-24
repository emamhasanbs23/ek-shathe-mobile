// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_requests.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateExpenseRequest {

 String get title; String get amount; int get paidBy; String get type; List<int>? get participantUserIds; String? get category; String? get receiptObjectKey;
/// Create a copy of CreateExpenseRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateExpenseRequestCopyWith<CreateExpenseRequest> get copyWith => _$CreateExpenseRequestCopyWithImpl<CreateExpenseRequest>(this as CreateExpenseRequest, _$identity);

  /// Serializes this CreateExpenseRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateExpenseRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateExpenseRequest&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.paidBy, _this.paidBy) || other.paidBy == _this.paidBy)&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.participantUserIds, _this.participantUserIds)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.receiptObjectKey, _this.receiptObjectKey) || other.receiptObjectKey == _this.receiptObjectKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateExpenseRequest;
  return Object.hash(runtimeType,_this.title,_this.amount,_this.paidBy,_this.type,const DeepCollectionEquality().hash(_this.participantUserIds),_this.category,_this.receiptObjectKey);
}

@override
String toString() {
  final _this = this as CreateExpenseRequest;
  return 'CreateExpenseRequest(title: ${_this.title}, amount: ${_this.amount}, paidBy: ${_this.paidBy}, type: ${_this.type}, participantUserIds: ${_this.participantUserIds}, category: ${_this.category}, receiptObjectKey: ${_this.receiptObjectKey})';
}


}

/// @nodoc
abstract mixin class $CreateExpenseRequestCopyWith<$Res>  {
  factory $CreateExpenseRequestCopyWith(CreateExpenseRequest value, $Res Function(CreateExpenseRequest) _then) = _$CreateExpenseRequestCopyWithImpl;
@useResult
$Res call({
 String title, String amount, int paidBy, String type, List<int>? participantUserIds, String? category, String? receiptObjectKey
});




}
/// @nodoc
class _$CreateExpenseRequestCopyWithImpl<$Res>
    implements $CreateExpenseRequestCopyWith<$Res> {
  _$CreateExpenseRequestCopyWithImpl(this._self, this._then);

  final CreateExpenseRequest _self;
  final $Res Function(CreateExpenseRequest) _then;

/// Create a copy of CreateExpenseRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? amount = null,Object? paidBy = null,Object? type = null,Object? participantUserIds = freezed,Object? category = freezed,Object? receiptObjectKey = freezed,}) {
  return _then(CreateExpenseRequest(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,paidBy: null == paidBy ? _self.paidBy : paidBy // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,participantUserIds: freezed == participantUserIds ? _self.participantUserIds : participantUserIds // ignore: cast_nullable_to_non_nullable
as List<int>?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,receiptObjectKey: freezed == receiptObjectKey ? _self.receiptObjectKey : receiptObjectKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateExpenseRequest].
extension CreateExpenseRequestPatterns on CreateExpenseRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateExpenseRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateExpenseRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateExpenseRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateExpenseRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateExpenseRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateExpenseRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String amount,  int paidBy,  String type,  List<int>? participantUserIds,  String? category,  String? receiptObjectKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateExpenseRequest() when $default != null:
return $default(_that.title,_that.amount,_that.paidBy,_that.type,_that.participantUserIds,_that.category,_that.receiptObjectKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String amount,  int paidBy,  String type,  List<int>? participantUserIds,  String? category,  String? receiptObjectKey)  $default,) {final _that = this;
switch (_that) {
case _CreateExpenseRequest():
return $default(_that.title,_that.amount,_that.paidBy,_that.type,_that.participantUserIds,_that.category,_that.receiptObjectKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String amount,  int paidBy,  String type,  List<int>? participantUserIds,  String? category,  String? receiptObjectKey)?  $default,) {final _that = this;
switch (_that) {
case _CreateExpenseRequest() when $default != null:
return $default(_that.title,_that.amount,_that.paidBy,_that.type,_that.participantUserIds,_that.category,_that.receiptObjectKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateExpenseRequest implements CreateExpenseRequest {
  const _CreateExpenseRequest({required this.title, required this.amount, required this.paidBy, required this.type,  List<int>? participantUserIds, this.category, this.receiptObjectKey}): _participantUserIds = participantUserIds;
  factory _CreateExpenseRequest.fromJson(Map<String, dynamic> json) => _$CreateExpenseRequestFromJson(json);

@override final  String title;
@override final  String amount;
@override final  int paidBy;
@override final  String type;
 final  List<int>? _participantUserIds;
@override List<int>? get participantUserIds {
  final value = _participantUserIds;
  if (value == null) return null;
  if (_participantUserIds is EqualUnmodifiableListView) return _participantUserIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? category;
@override final  String? receiptObjectKey;

/// Create a copy of CreateExpenseRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateExpenseRequestCopyWith<_CreateExpenseRequest> get copyWith => __$CreateExpenseRequestCopyWithImpl<_CreateExpenseRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateExpenseRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateExpenseRequest&&(identical(other.title, title) || other.title == title)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paidBy, paidBy) || other.paidBy == paidBy)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.participantUserIds, _participantUserIds)&&(identical(other.category, category) || other.category == category)&&(identical(other.receiptObjectKey, receiptObjectKey) || other.receiptObjectKey == receiptObjectKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,amount,paidBy,type,const DeepCollectionEquality().hash(_participantUserIds),category,receiptObjectKey);
}

@override
String toString() {
    return 'CreateExpenseRequest(title: $title, amount: $amount, paidBy: $paidBy, type: $type, participantUserIds: $participantUserIds, category: $category, receiptObjectKey: $receiptObjectKey)';
}


}

/// @nodoc
abstract mixin class _$CreateExpenseRequestCopyWith<$Res> implements $CreateExpenseRequestCopyWith<$Res> {
  factory _$CreateExpenseRequestCopyWith(_CreateExpenseRequest value, $Res Function(_CreateExpenseRequest) _then) = __$CreateExpenseRequestCopyWithImpl;
@override @useResult
$Res call({
 String title, String amount, int paidBy, String type, List<int>? participantUserIds, String? category, String? receiptObjectKey
});




}
/// @nodoc
class __$CreateExpenseRequestCopyWithImpl<$Res>
    implements _$CreateExpenseRequestCopyWith<$Res> {
  __$CreateExpenseRequestCopyWithImpl(this._self, this._then);

  final _CreateExpenseRequest _self;
  final $Res Function(_CreateExpenseRequest) _then;

/// Create a copy of CreateExpenseRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? amount = null,Object? paidBy = null,Object? type = null,Object? participantUserIds = freezed,Object? category = freezed,Object? receiptObjectKey = freezed,}) {
  return _then(_CreateExpenseRequest(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,paidBy: null == paidBy ? _self.paidBy : paidBy // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,participantUserIds: freezed == participantUserIds ? _self._participantUserIds : participantUserIds // ignore: cast_nullable_to_non_nullable
as List<int>?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,receiptObjectKey: freezed == receiptObjectKey ? _self.receiptObjectKey : receiptObjectKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$UpdateExpenseRequest {

 String? get title; String? get category; String? get amount; int? get paidBy; String? get type; List<int>? get participantUserIds;
/// Create a copy of UpdateExpenseRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateExpenseRequestCopyWith<UpdateExpenseRequest> get copyWith => _$UpdateExpenseRequestCopyWithImpl<UpdateExpenseRequest>(this as UpdateExpenseRequest, _$identity);

  /// Serializes this UpdateExpenseRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateExpenseRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateExpenseRequest&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.paidBy, _this.paidBy) || other.paidBy == _this.paidBy)&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.participantUserIds, _this.participantUserIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateExpenseRequest;
  return Object.hash(runtimeType,_this.title,_this.category,_this.amount,_this.paidBy,_this.type,const DeepCollectionEquality().hash(_this.participantUserIds));
}

@override
String toString() {
  final _this = this as UpdateExpenseRequest;
  return 'UpdateExpenseRequest(title: ${_this.title}, category: ${_this.category}, amount: ${_this.amount}, paidBy: ${_this.paidBy}, type: ${_this.type}, participantUserIds: ${_this.participantUserIds})';
}


}

/// @nodoc
abstract mixin class $UpdateExpenseRequestCopyWith<$Res>  {
  factory $UpdateExpenseRequestCopyWith(UpdateExpenseRequest value, $Res Function(UpdateExpenseRequest) _then) = _$UpdateExpenseRequestCopyWithImpl;
@useResult
$Res call({
 String? title, String? category, String? amount, int? paidBy, String? type, List<int>? participantUserIds
});




}
/// @nodoc
class _$UpdateExpenseRequestCopyWithImpl<$Res>
    implements $UpdateExpenseRequestCopyWith<$Res> {
  _$UpdateExpenseRequestCopyWithImpl(this._self, this._then);

  final UpdateExpenseRequest _self;
  final $Res Function(UpdateExpenseRequest) _then;

/// Create a copy of UpdateExpenseRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? category = freezed,Object? amount = freezed,Object? paidBy = freezed,Object? type = freezed,Object? participantUserIds = freezed,}) {
  return _then(UpdateExpenseRequest(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,paidBy: freezed == paidBy ? _self.paidBy : paidBy // ignore: cast_nullable_to_non_nullable
as int?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,participantUserIds: freezed == participantUserIds ? _self.participantUserIds : participantUserIds // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateExpenseRequest].
extension UpdateExpenseRequestPatterns on UpdateExpenseRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateExpenseRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateExpenseRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateExpenseRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateExpenseRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateExpenseRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateExpenseRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? category,  String? amount,  int? paidBy,  String? type,  List<int>? participantUserIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateExpenseRequest() when $default != null:
return $default(_that.title,_that.category,_that.amount,_that.paidBy,_that.type,_that.participantUserIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? category,  String? amount,  int? paidBy,  String? type,  List<int>? participantUserIds)  $default,) {final _that = this;
switch (_that) {
case _UpdateExpenseRequest():
return $default(_that.title,_that.category,_that.amount,_that.paidBy,_that.type,_that.participantUserIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? category,  String? amount,  int? paidBy,  String? type,  List<int>? participantUserIds)?  $default,) {final _that = this;
switch (_that) {
case _UpdateExpenseRequest() when $default != null:
return $default(_that.title,_that.category,_that.amount,_that.paidBy,_that.type,_that.participantUserIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateExpenseRequest implements UpdateExpenseRequest {
  const _UpdateExpenseRequest({this.title, this.category, this.amount, this.paidBy, this.type,  List<int>? participantUserIds}): _participantUserIds = participantUserIds;
  factory _UpdateExpenseRequest.fromJson(Map<String, dynamic> json) => _$UpdateExpenseRequestFromJson(json);

@override final  String? title;
@override final  String? category;
@override final  String? amount;
@override final  int? paidBy;
@override final  String? type;
 final  List<int>? _participantUserIds;
@override List<int>? get participantUserIds {
  final value = _participantUserIds;
  if (value == null) return null;
  if (_participantUserIds is EqualUnmodifiableListView) return _participantUserIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of UpdateExpenseRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateExpenseRequestCopyWith<_UpdateExpenseRequest> get copyWith => __$UpdateExpenseRequestCopyWithImpl<_UpdateExpenseRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateExpenseRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateExpenseRequest&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.paidBy, paidBy) || other.paidBy == paidBy)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.participantUserIds, _participantUserIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,category,amount,paidBy,type,const DeepCollectionEquality().hash(_participantUserIds));
}

@override
String toString() {
    return 'UpdateExpenseRequest(title: $title, category: $category, amount: $amount, paidBy: $paidBy, type: $type, participantUserIds: $participantUserIds)';
}


}

/// @nodoc
abstract mixin class _$UpdateExpenseRequestCopyWith<$Res> implements $UpdateExpenseRequestCopyWith<$Res> {
  factory _$UpdateExpenseRequestCopyWith(_UpdateExpenseRequest value, $Res Function(_UpdateExpenseRequest) _then) = __$UpdateExpenseRequestCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? category, String? amount, int? paidBy, String? type, List<int>? participantUserIds
});




}
/// @nodoc
class __$UpdateExpenseRequestCopyWithImpl<$Res>
    implements _$UpdateExpenseRequestCopyWith<$Res> {
  __$UpdateExpenseRequestCopyWithImpl(this._self, this._then);

  final _UpdateExpenseRequest _self;
  final $Res Function(_UpdateExpenseRequest) _then;

/// Create a copy of UpdateExpenseRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? category = freezed,Object? amount = freezed,Object? paidBy = freezed,Object? type = freezed,Object? participantUserIds = freezed,}) {
  return _then(_UpdateExpenseRequest(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,paidBy: freezed == paidBy ? _self.paidBy : paidBy // ignore: cast_nullable_to_non_nullable
as int?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,participantUserIds: freezed == participantUserIds ? _self._participantUserIds : participantUserIds // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}


}


/// @nodoc
mixin _$ReceiptUploadUrlRequest {

 String get contentType;
/// Create a copy of ReceiptUploadUrlRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceiptUploadUrlRequestCopyWith<ReceiptUploadUrlRequest> get copyWith => _$ReceiptUploadUrlRequestCopyWithImpl<ReceiptUploadUrlRequest>(this as ReceiptUploadUrlRequest, _$identity);

  /// Serializes this ReceiptUploadUrlRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReceiptUploadUrlRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceiptUploadUrlRequest&&(identical(other.contentType, _this.contentType) || other.contentType == _this.contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReceiptUploadUrlRequest;
  return Object.hash(runtimeType,_this.contentType);
}

@override
String toString() {
  final _this = this as ReceiptUploadUrlRequest;
  return 'ReceiptUploadUrlRequest(contentType: ${_this.contentType})';
}


}

/// @nodoc
abstract mixin class $ReceiptUploadUrlRequestCopyWith<$Res>  {
  factory $ReceiptUploadUrlRequestCopyWith(ReceiptUploadUrlRequest value, $Res Function(ReceiptUploadUrlRequest) _then) = _$ReceiptUploadUrlRequestCopyWithImpl;
@useResult
$Res call({
 String contentType
});




}
/// @nodoc
class _$ReceiptUploadUrlRequestCopyWithImpl<$Res>
    implements $ReceiptUploadUrlRequestCopyWith<$Res> {
  _$ReceiptUploadUrlRequestCopyWithImpl(this._self, this._then);

  final ReceiptUploadUrlRequest _self;
  final $Res Function(ReceiptUploadUrlRequest) _then;

/// Create a copy of ReceiptUploadUrlRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contentType = null,}) {
  return _then(ReceiptUploadUrlRequest(
contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReceiptUploadUrlRequest].
extension ReceiptUploadUrlRequestPatterns on ReceiptUploadUrlRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReceiptUploadUrlRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReceiptUploadUrlRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReceiptUploadUrlRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReceiptUploadUrlRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReceiptUploadUrlRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReceiptUploadUrlRequest() when $default != null:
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
case _ReceiptUploadUrlRequest() when $default != null:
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
case _ReceiptUploadUrlRequest():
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
case _ReceiptUploadUrlRequest() when $default != null:
return $default(_that.contentType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReceiptUploadUrlRequest implements ReceiptUploadUrlRequest {
  const _ReceiptUploadUrlRequest({required this.contentType});
  factory _ReceiptUploadUrlRequest.fromJson(Map<String, dynamic> json) => _$ReceiptUploadUrlRequestFromJson(json);

@override final  String contentType;

/// Create a copy of ReceiptUploadUrlRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceiptUploadUrlRequestCopyWith<_ReceiptUploadUrlRequest> get copyWith => __$ReceiptUploadUrlRequestCopyWithImpl<_ReceiptUploadUrlRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReceiptUploadUrlRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceiptUploadUrlRequest&&(identical(other.contentType, contentType) || other.contentType == contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,contentType);
}

@override
String toString() {
    return 'ReceiptUploadUrlRequest(contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$ReceiptUploadUrlRequestCopyWith<$Res> implements $ReceiptUploadUrlRequestCopyWith<$Res> {
  factory _$ReceiptUploadUrlRequestCopyWith(_ReceiptUploadUrlRequest value, $Res Function(_ReceiptUploadUrlRequest) _then) = __$ReceiptUploadUrlRequestCopyWithImpl;
@override @useResult
$Res call({
 String contentType
});




}
/// @nodoc
class __$ReceiptUploadUrlRequestCopyWithImpl<$Res>
    implements _$ReceiptUploadUrlRequestCopyWith<$Res> {
  __$ReceiptUploadUrlRequestCopyWithImpl(this._self, this._then);

  final _ReceiptUploadUrlRequest _self;
  final $Res Function(_ReceiptUploadUrlRequest) _then;

/// Create a copy of ReceiptUploadUrlRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contentType = null,}) {
  return _then(_ReceiptUploadUrlRequest(
contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ReceiptUploadUrlDto {

 String get uploadUrl; String get objectKey; String get publicUrl; int get expiresIn;
/// Create a copy of ReceiptUploadUrlDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceiptUploadUrlDtoCopyWith<ReceiptUploadUrlDto> get copyWith => _$ReceiptUploadUrlDtoCopyWithImpl<ReceiptUploadUrlDto>(this as ReceiptUploadUrlDto, _$identity);

  /// Serializes this ReceiptUploadUrlDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReceiptUploadUrlDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceiptUploadUrlDto&&(identical(other.uploadUrl, _this.uploadUrl) || other.uploadUrl == _this.uploadUrl)&&(identical(other.objectKey, _this.objectKey) || other.objectKey == _this.objectKey)&&(identical(other.publicUrl, _this.publicUrl) || other.publicUrl == _this.publicUrl)&&(identical(other.expiresIn, _this.expiresIn) || other.expiresIn == _this.expiresIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReceiptUploadUrlDto;
  return Object.hash(runtimeType,_this.uploadUrl,_this.objectKey,_this.publicUrl,_this.expiresIn);
}

@override
String toString() {
  final _this = this as ReceiptUploadUrlDto;
  return 'ReceiptUploadUrlDto(uploadUrl: ${_this.uploadUrl}, objectKey: ${_this.objectKey}, publicUrl: ${_this.publicUrl}, expiresIn: ${_this.expiresIn})';
}


}

/// @nodoc
abstract mixin class $ReceiptUploadUrlDtoCopyWith<$Res>  {
  factory $ReceiptUploadUrlDtoCopyWith(ReceiptUploadUrlDto value, $Res Function(ReceiptUploadUrlDto) _then) = _$ReceiptUploadUrlDtoCopyWithImpl;
@useResult
$Res call({
 String uploadUrl, String objectKey, String publicUrl, int expiresIn
});




}
/// @nodoc
class _$ReceiptUploadUrlDtoCopyWithImpl<$Res>
    implements $ReceiptUploadUrlDtoCopyWith<$Res> {
  _$ReceiptUploadUrlDtoCopyWithImpl(this._self, this._then);

  final ReceiptUploadUrlDto _self;
  final $Res Function(ReceiptUploadUrlDto) _then;

/// Create a copy of ReceiptUploadUrlDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uploadUrl = null,Object? objectKey = null,Object? publicUrl = null,Object? expiresIn = null,}) {
  return _then(ReceiptUploadUrlDto(
uploadUrl: null == uploadUrl ? _self.uploadUrl : uploadUrl // ignore: cast_nullable_to_non_nullable
as String,objectKey: null == objectKey ? _self.objectKey : objectKey // ignore: cast_nullable_to_non_nullable
as String,publicUrl: null == publicUrl ? _self.publicUrl : publicUrl // ignore: cast_nullable_to_non_nullable
as String,expiresIn: null == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReceiptUploadUrlDto].
extension ReceiptUploadUrlDtoPatterns on ReceiptUploadUrlDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReceiptUploadUrlDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReceiptUploadUrlDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReceiptUploadUrlDto value)  $default,){
final _that = this;
switch (_that) {
case _ReceiptUploadUrlDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReceiptUploadUrlDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReceiptUploadUrlDto() when $default != null:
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
case _ReceiptUploadUrlDto() when $default != null:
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
case _ReceiptUploadUrlDto():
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
case _ReceiptUploadUrlDto() when $default != null:
return $default(_that.uploadUrl,_that.objectKey,_that.publicUrl,_that.expiresIn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReceiptUploadUrlDto implements ReceiptUploadUrlDto {
  const _ReceiptUploadUrlDto({required this.uploadUrl, required this.objectKey, required this.publicUrl, required this.expiresIn});
  factory _ReceiptUploadUrlDto.fromJson(Map<String, dynamic> json) => _$ReceiptUploadUrlDtoFromJson(json);

@override final  String uploadUrl;
@override final  String objectKey;
@override final  String publicUrl;
@override final  int expiresIn;

/// Create a copy of ReceiptUploadUrlDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceiptUploadUrlDtoCopyWith<_ReceiptUploadUrlDto> get copyWith => __$ReceiptUploadUrlDtoCopyWithImpl<_ReceiptUploadUrlDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReceiptUploadUrlDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceiptUploadUrlDto&&(identical(other.uploadUrl, uploadUrl) || other.uploadUrl == uploadUrl)&&(identical(other.objectKey, objectKey) || other.objectKey == objectKey)&&(identical(other.publicUrl, publicUrl) || other.publicUrl == publicUrl)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uploadUrl,objectKey,publicUrl,expiresIn);
}

@override
String toString() {
    return 'ReceiptUploadUrlDto(uploadUrl: $uploadUrl, objectKey: $objectKey, publicUrl: $publicUrl, expiresIn: $expiresIn)';
}


}

/// @nodoc
abstract mixin class _$ReceiptUploadUrlDtoCopyWith<$Res> implements $ReceiptUploadUrlDtoCopyWith<$Res> {
  factory _$ReceiptUploadUrlDtoCopyWith(_ReceiptUploadUrlDto value, $Res Function(_ReceiptUploadUrlDto) _then) = __$ReceiptUploadUrlDtoCopyWithImpl;
@override @useResult
$Res call({
 String uploadUrl, String objectKey, String publicUrl, int expiresIn
});




}
/// @nodoc
class __$ReceiptUploadUrlDtoCopyWithImpl<$Res>
    implements _$ReceiptUploadUrlDtoCopyWith<$Res> {
  __$ReceiptUploadUrlDtoCopyWithImpl(this._self, this._then);

  final _ReceiptUploadUrlDto _self;
  final $Res Function(_ReceiptUploadUrlDto) _then;

/// Create a copy of ReceiptUploadUrlDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uploadUrl = null,Object? objectKey = null,Object? publicUrl = null,Object? expiresIn = null,}) {
  return _then(_ReceiptUploadUrlDto(
uploadUrl: null == uploadUrl ? _self.uploadUrl : uploadUrl // ignore: cast_nullable_to_non_nullable
as String,objectKey: null == objectKey ? _self.objectKey : objectKey // ignore: cast_nullable_to_non_nullable
as String,publicUrl: null == publicUrl ? _self.publicUrl : publicUrl // ignore: cast_nullable_to_non_nullable
as String,expiresIn: null == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
