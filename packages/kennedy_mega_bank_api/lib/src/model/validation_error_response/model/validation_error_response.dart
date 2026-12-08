import "package:freezed_annotation/freezed_annotation.dart";
import "package:kennedy_mega_bank_api/src/model/status_code/model/status_code.dart";

part "validation_error_response.freezed.dart";
part "validation_error_response.g.dart";

@freezed
abstract class ValidationErrorResponse with _$ValidationErrorResponse {
  /// Returns a new [ValidationErrorResponse] instance.
  const factory ValidationErrorResponse({
    @JsonKey(name: "message", required: true, includeIfNull: false)
    required String message,
    @JsonKey(
      name: "status",
      required: true,
      includeIfNull: false,
      unknownEnumValue: StatusCode.unknownDefaultOpenApi,
    )
    required StatusCode status,

    /// Validation messages. Note: also used for password errors on create-user (quirk).
    @JsonKey(
      name: "emailValidationsErrors",
      required: true,
      includeIfNull: false,
    )
    required List<String> emailValidationsErrors,
  }) = _ValidationErrorResponse;

  factory ValidationErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ValidationErrorResponseFromJson(json);
}
