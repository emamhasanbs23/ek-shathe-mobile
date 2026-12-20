import 'package:flutter/foundation.dart';

/// Search criteria for the Discover list: keyword and/or a date range.
///
/// A trip matches the range when its dates overlap it.
@immutable
class TripFilter {
  const TripFilter({this.query = '', this.range});

  static const empty = TripFilter();

  /// Free-text keyword, matched server-side against title, destination,
  /// origin and description.
  final String query;

  /// Inclusive date range (only the date part is used).
  final ({DateTime start, DateTime end})? range;

  String get trimmedQuery => query.trim();

  bool get hasQuery => trimmedQuery.isNotEmpty;

  bool get hasRange => range != null;

  bool get isActive => hasQuery || hasRange;

  TripFilter copyWith({String? query}) =>
      TripFilter(query: query ?? this.query, range: range);

  TripFilter withRange(({DateTime start, DateTime end})? range) =>
      TripFilter(query: query, range: range);

  @override
  bool operator ==(Object other) =>
      other is TripFilter &&
      other.trimmedQuery == trimmedQuery &&
      other.range == range;

  @override
  int get hashCode => Object.hash(trimmedQuery, range);
}
