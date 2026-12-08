import "dart:async";

import "package:bank_app/features/authentication/models/user/user.model.dart"
    show UserModel;
import "package:bank_app/shared/core/bank_logger/bank_logger.dart";
import "package:dio/dio.dart" show DioException;
import "package:kennedy_mega_bank_api/kennedy_mega_bank_api.dart"
    show AuthenticationApi, KennedyMegaBankApi;
import "package:multiple_result/multiple_result.dart" show Result;

class AuthenticationRepository({required final KennedyMegaBankApi _api}) {
  AuthenticationApi get _authApi {
    return _api.getAuthenticationApi();
  }

  UserModel? _currentUser;

  final StreamController<UserModel?> _userController =
      StreamController<UserModel?>.broadcast();

  Stream<UserModel?> get onUserChanges => _userController.stream;

  UserModel? get currentUser => _currentUser;

  void setCurrentUser(UserModel user) {
    _currentUser = user;
    _userController.add(user);
  }

  Future<Result<void, String>> deleteAccount({required UserModel user}) async {
    try {
      await _authApi.authenticationDeleteUserDelete();

      if (_currentUser?.id == user.id) {
        _clearCurrentUser();
      }

      return const Result.success(null);
    } on Object catch (error, stackTrace) {
      BankLogger.error(
        "Error deleting account",
        error: error,
        stackTrace: stackTrace,
      );
      return Result.error(_errorMessage(error));
    }
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    try {
      await _authApi.authenticationLogoutPost();
    } on Object catch (error, stackTrace) {
      BankLogger.error(
        "Error signing out",
        error: error,
        stackTrace: stackTrace,
      );
    } finally {
      _clearCurrentUser();
    }
  }

  void _clearCurrentUser() {
    _currentUser = null;
    _userController.add(null);
  }

  String _errorMessage(Object error) {
    return error is DioException
        ? error.message ??
              "Something unexpected happened. Please contact customer support"
        : "Something unexpected happened. Please contact customer support";
  }

  Future<void> dispose() async {
    await _userController.close();
  }
}
