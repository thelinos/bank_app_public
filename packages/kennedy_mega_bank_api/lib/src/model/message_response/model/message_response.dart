import "package:freezed_annotation/freezed_annotation.dart";
import "package:kennedy_mega_bank_api/src/model/status_code/model/status_code.dart";

part "message_response.freezed.dart";
part "message_response.g.dart";

@freezed
abstract class MessageResponse with _$MessageResponse {
  /// Returns a new [MessageResponse] instance.
  const factory MessageResponse({
    @JsonKey(name: "message", required: true, includeIfNull: false)
    required String message,
    @JsonKey(
      name: "status",
      required: true,
      includeIfNull: false,
      unknownEnumValue: StatusCode.unknownDefaultOpenApi,
    )
    required StatusCode status,
  }) = _MessageResponse;

  factory MessageResponse.fromJson(Map<String, dynamic> json) =>
      _$MessageResponseFromJson(json);
}
