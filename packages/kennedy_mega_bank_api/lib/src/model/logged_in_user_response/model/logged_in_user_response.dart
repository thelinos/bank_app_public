import "package:freezed_annotation/freezed_annotation.dart";
import "package:kennedy_mega_bank_api/src/model/status_code/model/status_code.dart";

part "logged_in_user_response.freezed.dart";
part "logged_in_user_response.g.dart";

@freezed
abstract class LoggedInUserResponse with _$LoggedInUserResponse {
  /// Returns a new [LoggedInUserResponse] instance.
  const factory LoggedInUserResponse({
    @JsonKey(name: "message", required: true, includeIfNull: false)
    required String message,
    @JsonKey(
      name: "status",
      required: true,
      includeIfNull: false,
      unknownEnumValue: StatusCode.unknownDefaultOpenApi,
    )
    required StatusCode status,
    @JsonKey(name: "id", required: true, includeIfNull: false)
    required String id,
    @JsonKey(name: "emailVerified", required: true, includeIfNull: false)
    required bool emailVerified, @JsonKey(name: "email", required: false, includeIfNull: false)
    String? email,
    @JsonKey(name: "createdAt", required: false, includeIfNull: false)
    DateTime? createdAt,
    @JsonKey(name: "updatedAt", required: false, includeIfNull: false)
    DateTime? updatedAt,
  }) = _LoggedInUserResponse;

  factory LoggedInUserResponse.fromJson(Map<String, dynamic> json) =>
      _$LoggedInUserResponseFromJson(json);
}
