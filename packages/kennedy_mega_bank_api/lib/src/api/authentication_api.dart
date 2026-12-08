//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import "dart:async";
import "dart:convert";

import "package:dio/dio.dart";
import "package:kennedy_mega_bank_api/src/deserialize.dart";
import "package:kennedy_mega_bank_api/src/model/create_user_response/model/created_user_response.dart";
import "package:kennedy_mega_bank_api/src/model/delete_user_response/model/deleted_user_response.dart";
import "package:kennedy_mega_bank_api/src/model/email_password_request/model/email_password_request.dart";
import "package:kennedy_mega_bank_api/src/model/email_request/model/email_request.dart";
import "package:kennedy_mega_bank_api/src/model/logged_in_user_response/model/logged_in_user_response.dart";
import "package:kennedy_mega_bank_api/src/model/message_response/model/message_response.dart";
import "package:kennedy_mega_bank_api/src/model/otp_sent_response/model/otp_sent_response.dart";
import "package:kennedy_mega_bank_api/src/model/reset_password_request/model/reset_password_request.dart";
import "package:kennedy_mega_bank_api/src/model/send_otp_request/model/send_otp_request.dart";
import "package:kennedy_mega_bank_api/src/model/user_envelope/model/user_envelope.dart";
import "package:kennedy_mega_bank_api/src/model/user_with_accounts_envelope/model/user_with_accounts_envelope.dart";
import "package:kennedy_mega_bank_api/src/model/verify_otp_request/model/verify_otp_request.dart";

class AuthenticationApi {
  const AuthenticationApi(this._dio);

  final Dio _dio;

  /// Register a user with email and password
  /// Creates a user, hashes the password with bcrypt, and sets &#x60;accessToken&#x60; + &#x60;refreshToken&#x60; cookies so the client is authenticated immediately. Email must be unique; duplicate emails return 409.
  ///
  /// Parameters:
  /// * [emailPasswordRequest]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [CreatedUserResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<CreatedUserResponse>> authenticationCreateUserPost({
    required EmailPasswordRequest emailPasswordRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/create-user";
    final options = Options(
      method: "POST",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{"secure": <Map<String, String>>[], ...?extra},
      contentType: "application/json",
      validateStatus: validateStatus,
    );

    dynamic bodyData;

    try {
      bodyData = jsonEncode(emailPasswordRequest);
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

    CreatedUserResponse? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<CreatedUserResponse, CreatedUserResponse>(
              rawData,
              "CreatedUserResponse",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<CreatedUserResponse>(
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

  /// Delete the authenticated user and all related records
  /// Deletes the user plus accounts, transactions, credentials, OAuth links, tokens, phone verifications, refresh sessions, and idempotency records in one transaction, then clears auth cookies. Bulk variants (&#x60;delete-many-users&#x60;, &#x60;delete-all-users&#x60;) exist in code but are not registered and return 404.
  ///
  /// Parameters:
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [DeletedUserResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<DeletedUserResponse>> authenticationDeleteUserDelete({
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/delete-user";
    final options = Options(
      method: "DELETE",
      headers: <String, dynamic>{...?headers},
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
      validateStatus: validateStatus,
    );

    final response = await _dio.request<Object>(
      path,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    DeletedUserResponse? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<DeletedUserResponse, DeletedUserResponse>(
              rawData,
              "DeletedUserResponse",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<DeletedUserResponse>(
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

  /// Request a password reset email
  /// Always returns the same 200 message whether or not the account exists (prevents email enumeration). If the user exists, a 1-hour reset token is created and emailed.
  ///
  /// Parameters:
  /// * [emailRequest]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MessageResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MessageResponse>> authenticationForgotPasswordPost({
    required EmailRequest emailRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/forgot-password";
    final options = Options(
      method: "POST",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{"secure": <Map<String, String>>[], ...?extra},
      contentType: "application/json",
      validateStatus: validateStatus,
    );

    dynamic bodyData;

    try {
      bodyData = jsonEncode(emailRequest);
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

    MessageResponse? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<MessageResponse, MessageResponse>(
              rawData,
              "MessageResponse",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MessageResponse>(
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

  /// Complete Google OAuth2 sign-in
  /// Google redirects here with &#x60;code&#x60; and &#x60;state&#x60;. The &#x60;state&#x60; query param must match the &#x60;googleOAuthState&#x60; cookie (CSRF protection). On success, auth cookies are set and the user is redirected to &#x60;{FRONTEND_URL}/auth/success&#x60;; failures redirect to &#x60;{FRONTEND_URL}/login?error&#x3D;...&#x60;.
  ///
  /// Parameters:
  /// * [code] - Authorization code from Google
  /// * [state] - Must equal the googleOAuthState cookie value
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> authenticationGoogleCallbackGet({
    required String code,
    required String state,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/google/callback";
    final options = Options(
      method: "GET",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{"secure": <Map<String, String>>[], ...?extra},
      validateStatus: validateStatus,
    );

    final queryParameters = <String, dynamic>{"code": code, "state": state};

    final response = await _dio.request<Object>(
      path,
      options: options,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return response;
  }

  /// Start Google OAuth2 sign-in
  /// Sets a short-lived &#x60;googleOAuthState&#x60; cookie and redirects (302) to Google. Only available when &#x60;GOOGLE_CLIENT_ID&#x60;/&#x60;GOOGLE_CLIENT_SECRET&#x60; are configured; otherwise returns 503.
  ///
  /// Parameters:
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> authenticationGoogleGet({
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/google";
    final options = Options(
      method: "GET",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{"secure": <Map<String, String>>[], ...?extra},
      validateStatus: validateStatus,
    );

    final response = await _dio.request<Object>(
      path,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return response;
  }

  /// Log in with email and password
  /// Verifies credentials and sets auth cookies. Returns the same \&quot;Invalid credentials\&quot; message for unknown email and wrong password to prevent account enumeration.
  ///
  /// Parameters:
  /// * [emailPasswordRequest]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [LoggedInUserResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<LoggedInUserResponse>> authenticationLoginPost({
    required EmailPasswordRequest emailPasswordRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/login";
    final options = Options(
      method: "POST",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{"secure": <Map<String, String>>[], ...?extra},
      contentType: "application/json",
      validateStatus: validateStatus,
    );

    dynamic bodyData;

    try {
      bodyData = jsonEncode(emailPasswordRequest);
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

    LoggedInUserResponse? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<LoggedInUserResponse, LoggedInUserResponse>(
              rawData,
              "LoggedInUserResponse",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<LoggedInUserResponse>(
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

  /// Log out and revoke the refresh-session family
  /// Revokes every refresh session in the current token family (so open &#x60;/me/stream&#x60; connections terminate within ~1s), then clears both auth cookies. Does not require authentication — safe to call even with expired cookies.
  ///
  /// Parameters:
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MessageResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MessageResponse>> authenticationLogoutPost({
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/logout";
    final options = Options(
      method: "POST",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{"secure": <Map<String, String>>[], ...?extra},
      validateStatus: validateStatus,
    );

    final response = await _dio.request<Object>(
      path,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MessageResponse? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<MessageResponse, MessageResponse>(
              rawData,
              "MessageResponse",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MessageResponse>(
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

  /// Get the current user profile and accounts
  /// One-time snapshot. Returns the user record (password excluded) including all bank &#x60;accounts&#x60;. For live updates use &#x60;/authentication/me/stream&#x60;.
  ///
  /// Parameters:
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [UserWithAccountsEnvelope] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<UserWithAccountsEnvelope>> authenticationMeGet({
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/me";
    final options = Options(
      method: "GET",
      headers: <String, dynamic>{...?headers},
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
      validateStatus: validateStatus,
    );

    final response = await _dio.request<Object>(
      path,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    UserWithAccountsEnvelope? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<UserWithAccountsEnvelope, UserWithAccountsEnvelope>(
              rawData,
              "UserWithAccountsEnvelope",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<UserWithAccountsEnvelope>(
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

  /// Stream live user and account updates (Server-Sent Events)
  /// Opens a &#x60;text/event-stream&#x60; connection. Sends an initial &#x60;me&#x60; event, then a &#x60;me-update&#x60; event whenever the serialized user+accounts snapshot changes (checked every 1s). A &#x60;: heartbeat&#x60; comment is written every 15s to keep proxies alive.  Events: - &#x60;me&#x60; — initial full snapshot (UserWithAccountsEnvelope JSON) - &#x60;me-update&#x60; — changed snapshot (same shape) - &#x60;authentication-expired&#x60; — terminal; the refresh-session family was revoked (logout, password reset, refresh-token reuse) or all sessions expired - &#x60;user-deleted&#x60; — terminal; the user no longer exists - &#x60;stream-error&#x60; — non-terminal; a poll failed (e.g. DB hiccup)  The stream resolves the &#x60;refreshToken&#x60; cookie to a session family at connect time, so it survives access-token refreshes but ends within ~1s of logout. Send **both** &#x60;accessToken&#x60; and &#x60;refreshToken&#x60; cookies. Clients should reconnect with backoff on disconnect; the server sends &#x60;retry: 3000&#x60;.
  ///
  /// Parameters:
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [String] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<String>> authenticationMeStreamGet({
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/me/stream";
    final options = Options(
      method: "GET",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{
        "secure": <Map<String, String>>[
          {
            "type": "apiKey",
            "name": "accessTokenCookie",
            "keyName": "accessToken",
            "where": "",
          },
          {
            "type": "apiKey",
            "name": "refreshTokenCookie",
            "keyName": "refreshToken",
            "where": "",
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final response = await _dio.request<Object>(
      path,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    String? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<String, String>(rawData, "String");
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<String>(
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

  /// Send a 6-digit OTP via SMS
  /// Generates an OTP valid for 5 minutes and sends it through Twilio. Requires Twilio credentials; without them &#x60;sendOTP&#x60; fails and the endpoint returns 500. A &#x60;PhoneVerification&#x60; record is created linked to the user if the phone number is already registered.
  ///
  /// Parameters:
  /// * [sendOtpRequest]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [OtpSentResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<OtpSentResponse>> authenticationPhoneSendOtpPost({
    required SendOtpRequest sendOtpRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/phone/send-otp";
    final options = Options(
      method: "POST",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{"secure": <Map<String, String>>[], ...?extra},
      contentType: "application/json",
      validateStatus: validateStatus,
    );

    dynamic bodyData;

    try {
      bodyData = jsonEncode(sendOtpRequest);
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

    OtpSentResponse? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<OtpSentResponse, OtpSentResponse>(
              rawData,
              "OtpSentResponse",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<OtpSentResponse>(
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

  /// Verify phone OTP and sign in
  /// Validates the OTP, creates a new passwordless user if the phone number is unknown (or marks an existing user phone-verified), then sets auth cookies and returns the full user object.
  ///
  /// Parameters:
  /// * [verifyOtpRequest]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [UserEnvelope] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<UserEnvelope>> authenticationPhoneVerifyOtpPost({
    required VerifyOtpRequest verifyOtpRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/phone/verify-otp";
    final options = Options(
      method: "POST",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{"secure": <Map<String, String>>[], ...?extra},
      contentType: "application/json",
      validateStatus: validateStatus,
    );

    dynamic bodyData;

    try {
      bodyData = jsonEncode(verifyOtpRequest);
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

    UserEnvelope? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<UserEnvelope, UserEnvelope>(
              rawData,
              "UserEnvelope",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<UserEnvelope>(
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

  /// Rotate the refresh token and issue a new token pair
  /// Requires the &#x60;refreshToken&#x60; cookie. Rotates the session: the presented token is revoked and a new access/refresh pair is issued in the same session family. Replaying an already-used refresh token revokes the entire family (theft detection) and returns 401.
  ///
  /// Parameters:
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [UserEnvelope] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<UserEnvelope>> authenticationRefreshPost({
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/refresh";
    final options = Options(
      method: "POST",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{
        "secure": <Map<String, String>>[
          {
            "type": "apiKey",
            "name": "refreshTokenCookie",
            "keyName": "refreshToken",
            "where": "",
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final response = await _dio.request<Object>(
      path,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    UserEnvelope? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<UserEnvelope, UserEnvelope>(
              rawData,
              "UserEnvelope",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<UserEnvelope>(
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

  /// Set a new password using a reset token
  /// Validates the token, updates the password, marks the token used, revokes all refresh sessions for the user, and clears auth cookies (client must log in again).
  ///
  /// Parameters:
  /// * [resetPasswordRequest]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MessageResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MessageResponse>> authenticationResetPasswordPost({
    required ResetPasswordRequest resetPasswordRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/reset-password";
    final options = Options(
      method: "POST",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{"secure": <Map<String, String>>[], ...?extra},
      contentType: "application/json",
      validateStatus: validateStatus,
    );

    dynamic bodyData;

    try {
      bodyData = jsonEncode(resetPasswordRequest);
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

    MessageResponse? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<MessageResponse, MessageResponse>(
              rawData,
              "MessageResponse",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MessageResponse>(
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

  /// Send an email verification link
  /// Generates a 24-hour email token and sends a verification link via SendGrid. Fails if the email is already verified.
  ///
  /// Parameters:
  /// * [emailRequest]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MessageResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MessageResponse>> authenticationSendVerificationEmailPost({
    required EmailRequest emailRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/send-verification-email";
    final options = Options(
      method: "POST",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{"secure": <Map<String, String>>[], ...?extra},
      contentType: "application/json",
      validateStatus: validateStatus,
    );

    dynamic bodyData;

    try {
      bodyData = jsonEncode(emailRequest);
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

    MessageResponse? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<MessageResponse, MessageResponse>(
              rawData,
              "MessageResponse",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MessageResponse>(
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

  /// Verify an email address using its token
  /// Token comes from the link emailed by &#x60;/send-verification-email&#x60;. Single-use; expires after 24 hours. Marks &#x60;emailVerified&#x60; on the user.
  ///
  /// Parameters:
  /// * [token]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MessageResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MessageResponse>> authenticationVerifyEmailGet({
    required String token,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    const path = "/authentication/verify-email";
    final options = Options(
      method: "GET",
      headers: <String, dynamic>{...?headers},
      extra: <String, dynamic>{"secure": <Map<String, String>>[], ...?extra},
      validateStatus: validateStatus,
    );

    final queryParameters = <String, dynamic>{"token": token};

    final response = await _dio.request<Object>(
      path,
      options: options,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MessageResponse? responseData;

    try {
      final rawData = response.data;
      responseData = rawData == null
          ? null
          : deserialize<MessageResponse, MessageResponse>(
              rawData,
              "MessageResponse",
            );
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MessageResponse>(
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
