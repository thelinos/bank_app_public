# kennedy_mega_bank_api.api.AuthenticationApi

## Load the API package
```dart
import 'package:kennedy_mega_bank_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**authenticationCreateUserPost**](AuthenticationApi.md#authenticationcreateuserpost) | **POST** /authentication/create-user | Register a user with email and password
[**authenticationDeleteUserDelete**](AuthenticationApi.md#authenticationdeleteuserdelete) | **DELETE** /authentication/delete-user | Delete the authenticated user and all related records
[**authenticationForgotPasswordPost**](AuthenticationApi.md#authenticationforgotpasswordpost) | **POST** /authentication/forgot-password | Request a password reset email
[**authenticationGoogleCallbackGet**](AuthenticationApi.md#authenticationgooglecallbackget) | **GET** /authentication/google/callback | Complete Google OAuth2 sign-in
[**authenticationGoogleGet**](AuthenticationApi.md#authenticationgoogleget) | **GET** /authentication/google | Start Google OAuth2 sign-in
[**authenticationLoginPost**](AuthenticationApi.md#authenticationloginpost) | **POST** /authentication/login | Log in with email and password
[**authenticationLogoutPost**](AuthenticationApi.md#authenticationlogoutpost) | **POST** /authentication/logout | Log out and revoke the refresh-session family
[**authenticationMeGet**](AuthenticationApi.md#authenticationmeget) | **GET** /authentication/me | Get the current user profile and accounts
[**authenticationMeStreamGet**](AuthenticationApi.md#authenticationmestreamget) | **GET** /authentication/me/stream | Stream live user and account updates (Server-Sent Events)
[**authenticationPhoneSendOtpPost**](AuthenticationApi.md#authenticationphonesendotppost) | **POST** /authentication/phone/send-otp | Send a 6-digit OTP via SMS
[**authenticationPhoneVerifyOtpPost**](AuthenticationApi.md#authenticationphoneverifyotppost) | **POST** /authentication/phone/verify-otp | Verify phone OTP and sign in
[**authenticationRefreshPost**](AuthenticationApi.md#authenticationrefreshpost) | **POST** /authentication/refresh | Rotate the refresh token and issue a new token pair
[**authenticationResetPasswordPost**](AuthenticationApi.md#authenticationresetpasswordpost) | **POST** /authentication/reset-password | Set a new password using a reset token
[**authenticationSendVerificationEmailPost**](AuthenticationApi.md#authenticationsendverificationemailpost) | **POST** /authentication/send-verification-email | Send an email verification link
[**authenticationVerifyEmailGet**](AuthenticationApi.md#authenticationverifyemailget) | **GET** /authentication/verify-email | Verify an email address using its token


# **authenticationCreateUserPost**
> CreatedUserResponse authenticationCreateUserPost(emailPasswordRequest)

Register a user with email and password

Creates a user, hashes the password with bcrypt, and sets `accessToken` + `refreshToken` cookies so the client is authenticated immediately. Email must be unique; duplicate emails return 409.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';

final api = KennedyMegaBankApi().getAuthenticationApi();
final EmailPasswordRequest emailPasswordRequest = {"email":"jane.doe@example.com","password":"Str0ng!Pass"}; // EmailPasswordRequest | 

try {
    final response = api.authenticationCreateUserPost(emailPasswordRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationCreateUserPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **emailPasswordRequest** | [**EmailPasswordRequest**](EmailPasswordRequest.md)|  | 

### Return type

[**CreatedUserResponse**](CreatedUserResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationDeleteUserDelete**
> DeletedUserResponse authenticationDeleteUserDelete()

Delete the authenticated user and all related records

Deletes the user plus accounts, transactions, credentials, OAuth links, tokens, phone verifications, refresh sessions, and idempotency records in one transaction, then clears auth cookies. Bulk variants (`delete-many-users`, `delete-all-users`) exist in code but are not registered and return 404.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';
// TODO Configure API key authorization: accessTokenCookie
//defaultApiClient.getAuthentication<ApiKeyAuth>('accessTokenCookie').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('accessTokenCookie').apiKeyPrefix = 'Bearer';

final api = KennedyMegaBankApi().getAuthenticationApi();

try {
    final response = api.authenticationDeleteUserDelete();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationDeleteUserDelete: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**DeletedUserResponse**](DeletedUserResponse.md)

### Authorization

[accessTokenCookie](../README.md#accessTokenCookie)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationForgotPasswordPost**
> MessageResponse authenticationForgotPasswordPost(emailRequest)

Request a password reset email

Always returns the same 200 message whether or not the account exists (prevents email enumeration). If the user exists, a 1-hour reset token is created and emailed.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';

final api = KennedyMegaBankApi().getAuthenticationApi();
final EmailRequest emailRequest = {"email":"jane.doe@example.com"}; // EmailRequest | 

try {
    final response = api.authenticationForgotPasswordPost(emailRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationForgotPasswordPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **emailRequest** | [**EmailRequest**](EmailRequest.md)|  | 

### Return type

[**MessageResponse**](MessageResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationGoogleCallbackGet**
> authenticationGoogleCallbackGet(code, state)

Complete Google OAuth2 sign-in

Google redirects here with `code` and `state`. The `state` query param must match the `googleOAuthState` cookie (CSRF protection). On success, auth cookies are set and the user is redirected to `{FRONTEND_URL}/auth/success`; failures redirect to `{FRONTEND_URL}/login?error=...`.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';

final api = KennedyMegaBankApi().getAuthenticationApi();
final String code = code_example; // String | Authorization code from Google
final String state = state_example; // String | Must equal the googleOAuthState cookie value

try {
    api.authenticationGoogleCallbackGet(code, state);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationGoogleCallbackGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **code** | **String**| Authorization code from Google | 
 **state** | **String**| Must equal the googleOAuthState cookie value | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationGoogleGet**
> authenticationGoogleGet()

Start Google OAuth2 sign-in

Sets a short-lived `googleOAuthState` cookie and redirects (302) to Google. Only available when `GOOGLE_CLIENT_ID`/`GOOGLE_CLIENT_SECRET` are configured; otherwise returns 503.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';

final api = KennedyMegaBankApi().getAuthenticationApi();

try {
    api.authenticationGoogleGet();
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationGoogleGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationLoginPost**
> LoggedInUserResponse authenticationLoginPost(emailPasswordRequest)

Log in with email and password

Verifies credentials and sets auth cookies. Returns the same \"Invalid credentials\" message for unknown email and wrong password to prevent account enumeration.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';

final api = KennedyMegaBankApi().getAuthenticationApi();
final EmailPasswordRequest emailPasswordRequest = {"email":"jane.doe@example.com","password":"Str0ng!Pass"}; // EmailPasswordRequest | 

try {
    final response = api.authenticationLoginPost(emailPasswordRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationLoginPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **emailPasswordRequest** | [**EmailPasswordRequest**](EmailPasswordRequest.md)|  | 

### Return type

[**LoggedInUserResponse**](LoggedInUserResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationLogoutPost**
> MessageResponse authenticationLogoutPost()

Log out and revoke the refresh-session family

Revokes every refresh session in the current token family (so open `/me/stream` connections terminate within ~1s), then clears both auth cookies. Does not require authentication — safe to call even with expired cookies.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';

final api = KennedyMegaBankApi().getAuthenticationApi();

try {
    final response = api.authenticationLogoutPost();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationLogoutPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**MessageResponse**](MessageResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationMeGet**
> UserWithAccountsEnvelope authenticationMeGet()

Get the current user profile and accounts

One-time snapshot. Returns the user record (password excluded) including all bank `accounts`. For live updates use `/authentication/me/stream`.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';
// TODO Configure API key authorization: accessTokenCookie
//defaultApiClient.getAuthentication<ApiKeyAuth>('accessTokenCookie').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('accessTokenCookie').apiKeyPrefix = 'Bearer';

final api = KennedyMegaBankApi().getAuthenticationApi();

try {
    final response = api.authenticationMeGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationMeGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**UserWithAccountsEnvelope**](UserWithAccountsEnvelope.md)

### Authorization

[accessTokenCookie](../README.md#accessTokenCookie)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationMeStreamGet**
> String authenticationMeStreamGet()

Stream live user and account updates (Server-Sent Events)

Opens a `text/event-stream` connection. Sends an initial `me` event, then a `me-update` event whenever the serialized user+accounts snapshot changes (checked every 1s). A `: heartbeat` comment is written every 15s to keep proxies alive.  Events: - `me` — initial full snapshot (UserWithAccountsEnvelope JSON) - `me-update` — changed snapshot (same shape) - `authentication-expired` — terminal; the refresh-session family was revoked (logout, password reset, refresh-token reuse) or all sessions expired - `user-deleted` — terminal; the user no longer exists - `stream-error` — non-terminal; a poll failed (e.g. DB hiccup)  The stream resolves the `refreshToken` cookie to a session family at connect time, so it survives access-token refreshes but ends within ~1s of logout. Send **both** `accessToken` and `refreshToken` cookies. Clients should reconnect with backoff on disconnect; the server sends `retry: 3000`.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';
// TODO Configure API key authorization: accessTokenCookie
//defaultApiClient.getAuthentication<ApiKeyAuth>('accessTokenCookie').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('accessTokenCookie').apiKeyPrefix = 'Bearer';
// TODO Configure API key authorization: refreshTokenCookie
//defaultApiClient.getAuthentication<ApiKeyAuth>('refreshTokenCookie').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('refreshTokenCookie').apiKeyPrefix = 'Bearer';

final api = KennedyMegaBankApi().getAuthenticationApi();

try {
    final response = api.authenticationMeStreamGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationMeStreamGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**String**

### Authorization

[accessTokenCookie](../README.md#accessTokenCookie), [refreshTokenCookie](../README.md#refreshTokenCookie)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/event-stream, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationPhoneSendOtpPost**
> OtpSentResponse authenticationPhoneSendOtpPost(sendOtpRequest)

Send a 6-digit OTP via SMS

Generates an OTP valid for 5 minutes and sends it through Twilio. Requires Twilio credentials; without them `sendOTP` fails and the endpoint returns 500. A `PhoneVerification` record is created linked to the user if the phone number is already registered.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';

final api = KennedyMegaBankApi().getAuthenticationApi();
final SendOtpRequest sendOtpRequest = {"phoneNumber":"+15551234567"}; // SendOtpRequest | 

try {
    final response = api.authenticationPhoneSendOtpPost(sendOtpRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationPhoneSendOtpPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **sendOtpRequest** | [**SendOtpRequest**](SendOtpRequest.md)|  | 

### Return type

[**OtpSentResponse**](OtpSentResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationPhoneVerifyOtpPost**
> UserEnvelope authenticationPhoneVerifyOtpPost(verifyOtpRequest)

Verify phone OTP and sign in

Validates the OTP, creates a new passwordless user if the phone number is unknown (or marks an existing user phone-verified), then sets auth cookies and returns the full user object.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';

final api = KennedyMegaBankApi().getAuthenticationApi();
final VerifyOtpRequest verifyOtpRequest = {"phoneNumber":"+15551234567","otp":"483920"}; // VerifyOtpRequest | 

try {
    final response = api.authenticationPhoneVerifyOtpPost(verifyOtpRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationPhoneVerifyOtpPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **verifyOtpRequest** | [**VerifyOtpRequest**](VerifyOtpRequest.md)|  | 

### Return type

[**UserEnvelope**](UserEnvelope.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationRefreshPost**
> UserEnvelope authenticationRefreshPost()

Rotate the refresh token and issue a new token pair

Requires the `refreshToken` cookie. Rotates the session: the presented token is revoked and a new access/refresh pair is issued in the same session family. Replaying an already-used refresh token revokes the entire family (theft detection) and returns 401.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';
// TODO Configure API key authorization: refreshTokenCookie
//defaultApiClient.getAuthentication<ApiKeyAuth>('refreshTokenCookie').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('refreshTokenCookie').apiKeyPrefix = 'Bearer';

final api = KennedyMegaBankApi().getAuthenticationApi();

try {
    final response = api.authenticationRefreshPost();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationRefreshPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**UserEnvelope**](UserEnvelope.md)

### Authorization

[refreshTokenCookie](../README.md#refreshTokenCookie)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationResetPasswordPost**
> MessageResponse authenticationResetPasswordPost(resetPasswordRequest)

Set a new password using a reset token

Validates the token, updates the password, marks the token used, revokes all refresh sessions for the user, and clears auth cookies (client must log in again).

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';

final api = KennedyMegaBankApi().getAuthenticationApi();
final ResetPasswordRequest resetPasswordRequest = {"token":"rt_9f8e7d6c5b4a3210","newPassword":"N3w!Str0ngPass"}; // ResetPasswordRequest | 

try {
    final response = api.authenticationResetPasswordPost(resetPasswordRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationResetPasswordPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **resetPasswordRequest** | [**ResetPasswordRequest**](ResetPasswordRequest.md)|  | 

### Return type

[**MessageResponse**](MessageResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationSendVerificationEmailPost**
> MessageResponse authenticationSendVerificationEmailPost(emailRequest)

Send an email verification link

Generates a 24-hour email token and sends a verification link via SendGrid. Fails if the email is already verified.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';

final api = KennedyMegaBankApi().getAuthenticationApi();
final EmailRequest emailRequest = {"email":"jane.doe@example.com"}; // EmailRequest | 

try {
    final response = api.authenticationSendVerificationEmailPost(emailRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationSendVerificationEmailPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **emailRequest** | [**EmailRequest**](EmailRequest.md)|  | 

### Return type

[**MessageResponse**](MessageResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authenticationVerifyEmailGet**
> MessageResponse authenticationVerifyEmailGet(token)

Verify an email address using its token

Token comes from the link emailed by `/send-verification-email`. Single-use; expires after 24 hours. Marks `emailVerified` on the user.

### Example
```dart
import 'package:kennedy_mega_bank_api/api.dart';

final api = KennedyMegaBankApi().getAuthenticationApi();
final String token = vt_9f8e7d6c5b4a3210; // String | 

try {
    final response = api.authenticationVerifyEmailGet(token);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticationApi->authenticationVerifyEmailGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **token** | **String**|  | 

### Return type

[**MessageResponse**](MessageResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

