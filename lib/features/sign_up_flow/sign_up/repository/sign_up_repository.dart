import "package:bank_app/features/authentication/models/status_user/status_user.model.dart"
    show StatusUser;
import "package:bank_app/features/authentication/models/user/user.model.dart"
    show UserModel;
import "package:fpdart/fpdart.dart" show Option, TaskEither;
import "package:kennedy_mega_bank_api/kennedy_mega_bank_api.dart"
    show AuthenticationApi, EmailPasswordRequest, KennedyMegaBankApi;

class SignUpRepository({required final KennedyMegaBankApi _api}) {
  AuthenticationApi get _authenticationEndpoint {
    return _api.getAuthenticationApi();
  }

  TaskEither<String, Option<UserModel>> signUpTask({
    required String email,
    required String password,
  }) {
    return TaskEither.tryCatch(
      () async {
        final emailPasswordRequest = EmailPasswordRequest(
          email: email,
          password: password,
        );

        final createUserResponse = await _authenticationEndpoint
            .authenticationCreateUserPost(
              emailPasswordRequest: emailPasswordRequest,
            );

        final userOption = Option.fromNullable(createUserResponse.data).map(
          (createdUser) => UserModel(
            email: createdUser.email ?? "",
            emailVerified: createdUser.emailVerified,
            id: createdUser.id,
            createdAt: createdUser.createdAt,
            updatedAt: createdUser.updatedAt,
            status: StatusUser(
              message: createdUser.message,
              status: createdUser.status,
            ),
          ),
        );

        return userOption;
      },
      (error, stackTrace) {
        return error.toString();
      },
    );
  }
}
