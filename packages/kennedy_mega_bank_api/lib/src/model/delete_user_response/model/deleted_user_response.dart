import "package:freezed_annotation/freezed_annotation.dart";
import "package:kennedy_mega_bank_api/src/model/status_code/model/status_code.dart";

part "deleted_user_response.freezed.dart";
part "deleted_user_response.g.dart";

@freezed
abstract class DeletedUserResponse with _$DeletedUserResponse {
  /// Returns a new [DeletedUserResponse] instance.
  const factory DeletedUserResponse({
    @JsonKey(name: "message", required: true, includeIfNull: false)
    required String message,
    @JsonKey(
      name: "status",
      required: true,
      includeIfNull: false,
      unknownEnumValue: StatusCode.unknownDefaultOpenApi,
    )
    required StatusCode status,
    @JsonKey(name: "deletedUserId", required: true, includeIfNull: false)
    required String deletedUserId,
  }) = _DeletedUserResponse;

  factory DeletedUserResponse.fromJson(Map<String, dynamic> json) =>
      _$DeletedUserResponseFromJson(json);
}
