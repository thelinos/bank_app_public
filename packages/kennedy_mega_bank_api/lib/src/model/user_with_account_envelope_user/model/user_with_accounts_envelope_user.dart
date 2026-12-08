import "package:freezed_annotation/freezed_annotation.dart";
import "package:kennedy_mega_bank_api/src/model/account/model/account.dart";

part "user_with_accounts_envelope_user.freezed.dart";
part "user_with_accounts_envelope_user.g.dart";

@freezed
abstract class UserWithAccountsEnvelopeUser
    with _$UserWithAccountsEnvelopeUser {
  /// Returns a new [UserWithAccountsEnvelopeUser] instance.
  const factory UserWithAccountsEnvelopeUser({
    @JsonKey(name: "id", required: false, includeIfNull: false) String? id,
    @JsonKey(name: "email", required: false, includeIfNull: false)
    String? email,
    @JsonKey(name: "phoneNumber", required: false, includeIfNull: false)
    String? phoneNumber,
    @JsonKey(name: "name", required: false, includeIfNull: false) String? name,
    @JsonKey(name: "emailVerified", required: false, includeIfNull: false)
    bool? emailVerified,
    @JsonKey(name: "phoneVerified", required: false, includeIfNull: false)
    bool? phoneVerified,
    @JsonKey(name: "createdAt", required: false, includeIfNull: false)
    DateTime? createdAt,
    @JsonKey(name: "updatedAt", required: false, includeIfNull: false)
    DateTime? updatedAt,
    @JsonKey(name: "accounts", required: false, includeIfNull: false)
    List<Account>? accounts,
  }) = _UserWithAccountsEnvelopeUser;

  factory UserWithAccountsEnvelopeUser.fromJson(Map<String, dynamic> json) =>
      _$UserWithAccountsEnvelopeUserFromJson(json);
}
