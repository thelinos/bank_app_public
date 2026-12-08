import "package:dio/dio.dart";
import "package:kennedy_mega_bank_api/kennedy_mega_bank_api.dart"
    show AuthenticationApi, KennedyMegaBankApi;
import "package:multiple_result/multiple_result.dart" show Result;

// TODO(thelinos): Remove the data layer found in any feature. The KennedyMegaBankApi will serve as the data layer itself, so there won't be a need to write boilerplates.
class AuthenticationData({required final KennedyMegaBankApi api}) {
  AuthenticationApi get _authApi {
    return api.getAuthenticationApi();
  }

  Result<Future<String?>, String> get logout {
    return Result.tryCatch<Future<String?>, String>(
      () async {
        final logoutResponse = await _authApi.authenticationLogoutPost();

        return logoutResponse.data?.message;
      },
      (error, stackTrace) {
        return error is DioException
            ? error.message ?? "Something unexpected happened. Please contact customer support"
            : "Something unexpected happened. Please contact customer support";
      },
    );
  }
}
