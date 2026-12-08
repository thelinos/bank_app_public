import "package:freezed_annotation/freezed_annotation.dart";
import "package:kennedy_mega_bank_api/src/model/status_code/model/status_code.dart";
import "package:kennedy_mega_bank_api/src/model/user_profile/model/user_profile.dart";

part "user_envelope.freezed.dart";
part "user_envelope.g.dart";

@freezed
abstract class UserEnvelope with _$UserEnvelope {
  /// Returns a new [UserEnvelope] instance.
  const factory UserEnvelope({
    @JsonKey(name: "message", required: true, includeIfNull: false)
    required String message,
    @JsonKey(
      name: "status",
      required: true,
      includeIfNull: false,
      unknownEnumValue: StatusCode.unknownDefaultOpenApi,
    )
    required StatusCode status,
    @JsonKey(name: "user", required: true, includeIfNull: false)
    required UserProfile user,
  }) = _UserEnvelope;

  factory UserEnvelope.fromJson(Map<String, dynamic> json) =>
      _$UserEnvelopeFromJson(json);
}
