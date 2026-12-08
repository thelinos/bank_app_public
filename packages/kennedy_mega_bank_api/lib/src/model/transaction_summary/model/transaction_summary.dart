import "package:freezed_annotation/freezed_annotation.dart";

part "transaction_summary.freezed.dart";
part "transaction_summary.g.dart";

@freezed
abstract class TransactionSummary with _$TransactionSummary {
  /// Returns a new [TransactionSummary] instance.
  const factory TransactionSummary({
    @JsonKey(name: "id", required: false, includeIfNull: false) String? id,
    @JsonKey(name: "accountId", required: false, includeIfNull: false)
    String? accountId,
    @JsonKey(name: "amount", required: false, includeIfNull: false)
    String? amount,
    @JsonKey(name: "currency", required: false, includeIfNull: false)
    String? currency,
    @JsonKey(
      name: "type",
      required: false,
      includeIfNull: false,
      unknownEnumValue: TransactionSummaryTypeEnum.unknownDefaultOpenApi,
    )
    TransactionSummaryTypeEnum? type,
    @JsonKey(name: "description", required: false, includeIfNull: false)
    String? description,
    @JsonKey(name: "createdAt", required: false, includeIfNull: false)
    DateTime? createdAt,
  }) = _TransactionSummary;

  factory TransactionSummary.fromJson(Map<String, dynamic> json) =>
      _$TransactionSummaryFromJson(json);
}

enum TransactionSummaryTypeEnum {
  @JsonValue("credit")
  credit("credit"),
  @JsonValue("debit")
  debit("debit"),
  @JsonValue("unknown_default_open_api")
  unknownDefaultOpenApi("unknown_default_open_api");

  const TransactionSummaryTypeEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
