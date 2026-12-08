import "package:freezed_annotation/freezed_annotation.dart";

part "account.freezed.dart";
part "account.g.dart";

@freezed
abstract class Account with _$Account {
  /// Returns a new [Account] instance.
  const factory Account({
    @JsonKey(name: "id", required: false, includeIfNull: false) String? id,
    @JsonKey(name: "userId", required: false, includeIfNull: false)
    String? userId,
    @JsonKey(
      name: "accountType",
      required: false,
      includeIfNull: false,
      unknownEnumValue: AccountAccountTypeEnum.unknownDefaultOpenApi,
    )
    AccountAccountTypeEnum? accountType,

    /// Raw minor units as string (BigInt serialization)
    @JsonKey(name: "balanceMinorUnits", required: false, includeIfNull: false)
    String? balanceMinorUnits,
    @JsonKey(name: "currency", required: false, includeIfNull: false)
    String? currency,
    @JsonKey(name: "createdAt", required: false, includeIfNull: false)
    DateTime? createdAt,
    @JsonKey(name: "updatedAt", required: false, includeIfNull: false)
    DateTime? updatedAt,
  }) = _Account;

  factory Account.fromJson(Map<String, dynamic> json) =>
      _$AccountFromJson(json);
}

enum AccountAccountTypeEnum {
  @JsonValue("checking")
  checking("checking"),
  @JsonValue("savings")
  savings("savings"),
  @JsonValue("unknown_default_open_api")
  unknownDefaultOpenApi("unknown_default_open_api");

  const AccountAccountTypeEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
