import "package:bank_app/features/authentication/models/status_user/status_user.model.dart"
    show StatusUser;
import "package:bank_app/features/authentication/models/user/user.model.dart"
    show UserModel;
import "package:bank_app/features/sign_in/data/sign_in_data.dart"
    show SignInData;
import "package:fpdart/fpdart.dart" show Option;
import "package:multiple_result/multiple_result.dart" show Result;

class SignInRepository({required final SignInData _signInData}) {
  Future<Result<Option<UserModel>, String>> signInResult({
    required String email,
    required String password,
  }) async {
    final signInResult = await _signInData
        .signInUserTask(email, password)
        .run();

    return signInResult.fold<Result<Option<UserModel>, String>>(
      (error) {
        return Result.error(error.toString());
      },
      (loggedInUserOption) {
        return Result.success(
          loggedInUserOption.map(
            (loggedInUser) => UserModel(
              email: loggedInUser.email ?? "",
              emailVerified: loggedInUser.emailVerified,
              id: loggedInUser.id,
              status: StatusUser(
                message: loggedInUser.message,
                status: loggedInUser.status,
              ),
              createdAt: loggedInUser.createdAt,
              updatedAt: loggedInUser.updatedAt,
            ),
          ),
        );
      },
    );
  }
}
