// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_trip_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateTripRequest {

 String get destination; String get startDate; String get endDate; int get capacity; String? get title; String? get description; String? get origin;
/// Create a copy of CreateTripRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateTripRequestCopyWith<CreateTripRequest> get copyWith => _$CreateTripRequestCopyWithImpl<CreateTripRequest>(this as CreateTripRequest, _$identity);

  /// Serializes this CreateTripRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateTripRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateTripRequest&&(identical(other.destination, _this.destination) || other.destination == _this.destination)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.origin, _this.origin) || other.origin == _this.origin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateTripRequest;
  return Object.hash(runtimeType,_this.destination,_this.startDate,_this.endDate,_this.capacity,_this.title,_this.description,_this.origin);
}

@override
String toString() {
  final _this = this as CreateTripRequest;
  return 'CreateTripRequest(destination: ${_this.destination}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, capacity: ${_this.capacity}, title: ${_this.title}, description: ${_this.description}, origin: ${_this.origin})';
}


}

/// @nodoc
abstract mixin class $CreateTripRequestCopyWith<$Res>  {
  factory $CreateTripRequestCopyWith(CreateTripRequest value, $Res Function(CreateTripRequest) _then) = _$CreateTripRequestCopyWithImpl;
@useResult
$Res call({
 String destination, String startDate, String endDate, int capacity, String? title, String? description, String? origin
});




}
/// @nodoc
class _$CreateTripRequestCopyWithImpl<$Res>
    implements $CreateTripRequestCopyWith<$Res> {
  _$CreateTripRequestCopyWithImpl(this._self, this._then);

  final CreateTripRequest _self;
  final $Res Function(CreateTripRequest) _then;

/// Create a copy of CreateTripRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? destination = null,Object? startDate = null,Object? endDate = null,Object? capacity = null,Object? title = freezed,Object? description = freezed,Object? origin = freezed,}) {
  return _then(CreateTripRequest(
destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateTripRequest].
extension CreateTripRequestPatterns on CreateTripRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateTripRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateTripRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateTripRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateTripRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateTripRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateTripRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String destination,  String startDate,  String endDate,  int capacity,  String? title,  String? description,  String? origin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateTripRequest() when $default != null:
return $default(_that.destination,_that.startDate,_that.endDate,_that.capacity,_that.title,_that.description,_that.origin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String destination,  String startDate,  String endDate,  int capacity,  String? title,  String? description,  String? origin)  $default,) {final _that = this;
switch (_that) {
case _CreateTripRequest():
return $default(_that.destination,_that.startDate,_that.endDate,_that.capacity,_that.title,_that.description,_that.origin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String destination,  String startDate,  String endDate,  int capacity,  String? title,  String? description,  String? origin)?  $default,) {final _that = this;
switch (_that) {
case _CreateTripRequest() when $default != null:
return $default(_that.destination,_that.startDate,_that.endDate,_that.capacity,_that.title,_that.description,_that.origin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateTripRequest implements CreateTripRequest {
  const _CreateTripRequest({required this.destination, required this.startDate, required this.endDate, required this.capacity, this.title, this.description, this.origin});
  factory _CreateTripRequest.fromJson(Map<String, dynamic> json) => _$CreateTripRequestFromJson(json);

@override final  String destination;
@override final  String startDate;
@override final  String endDate;
@override final  int capacity;
@override final  String? title;
@override final  String? description;
@override final  String? origin;

/// Create a copy of CreateTripRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateTripRequestCopyWith<_CreateTripRequest> get copyWith => __$CreateTripRequestCopyWithImpl<_CreateTripRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateTripRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateTripRequest&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.origin, origin) || other.origin == origin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,destination,startDate,endDate,capacity,title,description,origin);
}

@override
String toString() {
    return 'CreateTripRequest(destination: $destination, startDate: $startDate, endDate: $endDate, capacity: $capacity, title: $title, description: $description, origin: $origin)';
}


}

/// @nodoc
abstract mixin class _$CreateTripRequestCopyWith<$Res> implements $CreateTripRequestCopyWith<$Res> {
  factory _$CreateTripRequestCopyWith(_CreateTripRequest value, $Res Function(_CreateTripRequest) _then) = __$CreateTripRequestCopyWithImpl;
@override @useResult
$Res call({
 String destination, String startDate, String endDate, int capacity, String? title, String? description, String? origin
});




}
/// @nodoc
class __$CreateTripRequestCopyWithImpl<$Res>
    implements _$CreateTripRequestCopyWith<$Res> {
  __$CreateTripRequestCopyWithImpl(this._self, this._then);

  final _CreateTripRequest _self;
  final $Res Function(_CreateTripRequest) _then;

/// Create a copy of CreateTripRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? destination = null,Object? startDate = null,Object? endDate = null,Object? capacity = null,Object? title = freezed,Object? description = freezed,Object? origin = freezed,}) {
  return _then(_CreateTripRequest(
destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
