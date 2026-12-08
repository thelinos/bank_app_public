import "package:freezed_annotation/freezed_annotation.dart";
import "package:kennedy_mega_bank_api/src/model/status_code/model/status_code.dart";

part "password_reset_error_response.freezed.dart";
part "password_reset_error_response.g.dart";

@freezed
abstract class PasswordResetErrorResponse with _$PasswordResetErrorResponse {
  /// Returns a new [PasswordResetErrorResponse] instance.
  const factory PasswordResetErrorResponse({
    @JsonKey(name: "message", required: true, includeIfNull: false)
    required String message,
    @JsonKey(
      name: "status",
      required: true,
      includeIfNull: false,
      unknownEnumValue: StatusCode.unknownDefaultOpenApi,
    )
    required StatusCode status,
    @JsonKey(name: "errors", required: false, includeIfNull: false)
    List<String>? errors,
  }) = _PasswordResetErrorResponse;

  factory PasswordResetErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$PasswordResetErrorResponseFromJson(json);
}
