part of "customer_full_personal_info_bloc.dart";

@freezed
abstract class CustomerFullPersonalInfoState
    with _$CustomerFullPersonalInfoState {
  const factory({
    String? picErrorMessage,
    String? errorMessage,
    UserModel? user,
    CroppedFile? customerPic,
    @Default(FormzSubmissionStatus.initial) FormzSubmissionStatus status,
  }) = _CustomerFullPersonalInfoState;
}
