# kennedy_mega_bank_api.api.TransactionsApi

## Load the API package
```dart
import 'package:kennedy_mega_bank_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**transactionsPost**](TransactionsApi.md#transactionspost) | **POST** /transactions | Create a debit or authorized credit transaction


# **transactionsPost**
> TransactionEnvelope transactionsPost(idempotencyKey, createTransactionRequest)

Create a debit or authorized credit transaction

Atomic ledger operation: validates the account, parses the amount in the account currency's minor-unit precision, applies the balance change, records the transaction, and stores the response for idempotent replay — all in one DB transaction.  - `debit` requires the account to belong to the caller and have sufficient funds. - `credit` requires the caller's user ID to be listed in `LEDGER_CREDIT_USER_IDS`; authorized operators may credit any account. - `Idempotency-Key` header is required (8–128 chars, `[A-Za-z0-9._:-]`). Replaying the same key + identical request returns the stored 201 response; same key + different request returns 409.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';
// TODO Configure API key authorization: accessTokenCookie
//defaultApiClient.getAuthentication<ApiKeyAuth>('accessTokenCookie').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('accessTokenCookie').apiKeyPrefix = 'Bearer';

final api = KennedyMegaBankApi().getTransactionsApi();
final String idempotencyKey = tx-2026-11-30-debit-001; // String | 
final CreateTransactionRequest createTransactionRequest = {"accountId":"acc-1234-uuid","amount":"25.50","type":"debit","description":"Coffee"}; // CreateTransactionRequest | 

try {
    final response = api.transactionsPost(idempotencyKey, createTransactionRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TransactionsApi->transactionsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **idempotencyKey** | **String**|  | 
 **createTransactionRequest** | [**CreateTransactionRequest**](CreateTransactionRequest.md)|  | 

### Return type

[**TransactionEnvelope**](TransactionEnvelope.md)

### Authorization

[accessTokenCookie](../README.md#accessTokenCookie)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

