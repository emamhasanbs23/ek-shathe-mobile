import 'package:ek_shathe_mobile/core/network/api/api_envelope.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bookmark_responses.freezed.dart';
part 'bookmark_responses.g.dart';

/// Reply to saving or removing a bookmark.
@freezed
abstract class BookmarkStatusResponse
    with _$BookmarkStatusResponse
    implements ApiResponse {
  const factory BookmarkStatusResponse({
    bool? success,
    String? message,
    BookmarkStatus? data,
  }) = _BookmarkStatusResponse;

  factory BookmarkStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$BookmarkStatusResponseFromJson(json);
}

@freezed
abstract class BookmarkStatus with _$BookmarkStatus {
  const factory BookmarkStatus({
    required int tripId,
    required bool bookmarked,
  }) = _BookmarkStatus;

  factory BookmarkStatus.fromJson(Map<String, dynamic> json) =>
      _$BookmarkStatusFromJson(json);
}
