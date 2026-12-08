import "package:freezed_annotation/freezed_annotation.dart";

part "account_summary.freezed.dart";
part "account_summary.g.dart";

@freezed
abstract class AccountSummary with _$AccountSummary {
  /// Returns a new [AccountSummary] instance.
  const factory AccountSummary({
    @JsonKey(name: "id", required: false, includeIfNull: false) String? id,
    @JsonKey(name: "userId", required: false, includeIfNull: false)
    String? userId,
    @JsonKey(
      name: "accountType",
      required: false,
      includeIfNull: false,
      unknownEnumValue: AccountSummaryAccountTypeEnum.unknownDefaultOpenApi,
    )
    AccountSummaryAccountTypeEnum? accountType,

    /// Formatted major-unit string
    @JsonKey(name: "balance", required: false, includeIfNull: false)
    String? balance,
    @JsonKey(name: "currency", required: false, includeIfNull: false)
    String? currency,
    @JsonKey(name: "createdAt", required: false, includeIfNull: false)
    DateTime? createdAt,
    @JsonKey(name: "updatedAt", required: false, includeIfNull: false)
    DateTime? updatedAt,
  }) = _AccountSummary;

  factory AccountSummary.fromJson(Map<String, dynamic> json) =>
      _$AccountSummaryFromJson(json);
}

enum AccountSummaryAccountTypeEnum {
  @JsonValue("checking")
  checking("checking"),
  @JsonValue("savings")
  savings("savings"),
  @JsonValue("unknown_default_open_api")
  unknownDefaultOpenApi("unknown_default_open_api");

  const AccountSummaryAccountTypeEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
