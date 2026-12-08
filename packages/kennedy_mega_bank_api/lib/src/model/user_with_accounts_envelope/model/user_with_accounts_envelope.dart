import "package:freezed_annotation/freezed_annotation.dart";
import "package:kennedy_mega_bank_api/src/model/status_code/model/status_code.dart";
import "package:kennedy_mega_bank_api/src/model/user_with_account_envelope_user/model/user_with_accounts_envelope_user.dart";

part "user_with_accounts_envelope.freezed.dart";
part "user_with_accounts_envelope.g.dart";

@freezed
abstract class UserWithAccountsEnvelope with _$UserWithAccountsEnvelope {
  /// Returns a new [UserWithAccountsEnvelope] instance.
  const factory UserWithAccountsEnvelope({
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
    required UserWithAccountsEnvelopeUser user,
  }) = _UserWithAccountsEnvelope;

  factory UserWithAccountsEnvelope.fromJson(Map<String, dynamic> json) =>
      _$UserWithAccountsEnvelopeFromJson(json);
}
