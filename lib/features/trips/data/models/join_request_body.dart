import 'package:freezed_annotation/freezed_annotation.dart';

part 'join_request_body.freezed.dart';
part 'join_request_body.g.dart';

@freezed
abstract class JoinRequestBody with _$JoinRequestBody {
  const factory JoinRequestBody({
    String? message,
  }) = _JoinRequestBody;

  factory JoinRequestBody.fromJson(Map<String, dynamic> json) =>
      _$JoinRequestBodyFromJson(json);
}
