import "package:freezed_annotation/freezed_annotation.dart";
import "package:kennedy_mega_bank_api/src/model/account_summary/model/account_summary.dart";
import "package:kennedy_mega_bank_api/src/model/status_code/model/status_code.dart";
import "package:kennedy_mega_bank_api/src/model/transaction_summary/model/transaction_summary.dart";

part "transaction_envelope.freezed.dart";
part "transaction_envelope.g.dart";

@freezed
abstract class TransactionEnvelope with _$TransactionEnvelope {
  /// Returns a new [TransactionEnvelope] instance.
  const factory TransactionEnvelope({
    @JsonKey(name: "message", required: true, includeIfNull: false)
    required String message,
    @JsonKey(
      name: "status",
      required: true,
      includeIfNull: false,
      unknownEnumValue: StatusCode.unknownDefaultOpenApi,
    )
    required StatusCode status,
    @JsonKey(name: "account", required: true, includeIfNull: false)
    required AccountSummary account,
    @JsonKey(name: "transaction", required: true, includeIfNull: false)
    required TransactionSummary transaction,
  }) = _TransactionEnvelope;

  factory TransactionEnvelope.fromJson(Map<String, dynamic> json) =>
      _$TransactionEnvelopeFromJson(json);
}
