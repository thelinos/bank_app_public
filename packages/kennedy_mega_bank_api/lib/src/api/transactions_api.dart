//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import "dart:async";
import "dart:convert";

import "package:dio/dio.dart";
import "package:kennedy_mega_bank_api/src/deserialize.dart";
import "package:kennedy_mega_bank_api/src/model/create_transaction_request/model/create_transaction_request.dart";
import "package:kennedy_mega_bank_api/src/model/transaction_envelope/model/transaction_envelope.dart";

class TransactionsApi {
  const TransactionsApi(this._dio);

  final Dio _dio;

  /// Create a debit or authorized credit transaction
  /// Atomic ledger operation: validates the account, parses the amount in the account currency&#39;s minor-unit precision, applies the balance change, records the transaction, and stores the response for idempotent replay — all in one DB transaction.  - &#x60;debit&#x60; requires the account to belong to the caller and have sufficient funds. - &#x60;credit&#x60; requires the caller&#39;s user ID to be listed in &#x60;LEDGER_CREDIT_USER_IDS&#x60;; authorized operators may credit any account. - &#x60;Idempotency-Key&#x60; header is required (8–128 chars, &#x60;[A-Za-z0-9._:-]&#x60;). Replaying the same key + identical request returns the stored 201 response; same key + different request returns 409.
  ///
  /// Parameters:
  /// * [idempotencyKey]
  /// * [createTransactionRequest]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TransactionEnvelope] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TransactionEnvelope>> transactionsPost({
    required String idempotencyKey,
    required CreateTransactionRequest createTransactionRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/transactions";
    final options = Options(
      method: "POST",
      headers: <String, dynamic>{
        "Idempotency-Key": idempotencyKey,
        ...?headers,
      },
      extra: <String, dynamic>{
        "secure": <Map<String, String>>[
          {
            "type": "apiKey",
            "name": "accessTokenCookie",
            "keyName": "accessToken",
            "where": "",
          },
        ],
        ...?extra,
      },
      contentType: "application/json",
      validateStatus: validateStatus,
    );

    dynamic bodyData;

    try {
      bodyData = jsonEncode(createTransactionRequest);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: options.compose(_dio.options, path),
        error: error,
        stackTrace: stackTrace,
      );
    }

    final response = await _dio.request<Object>(
      path,
      data: bodyData,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    TransactionEnvelope? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<TransactionEnvelope, TransactionEnvelope>(
              rawData,
              "TransactionEnvelope",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TransactionEnvelope>(
      data: responseData,
      headers: response.headers,
      isRedirect: response.isRedirect,
      requestOptions: response.requestOptions,
      redirects: response.redirects,
      statusCode: response.statusCode,
      statusMessage: response.statusMessage,
      extra: response.extra,
    );
  }
}
