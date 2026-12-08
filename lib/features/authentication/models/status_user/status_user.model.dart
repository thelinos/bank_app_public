import "package:freezed_annotation/freezed_annotation.dart";
import "package:kennedy_mega_bank_api/kennedy_mega_bank_api.dart"
    show StatusCode;

part "status_user.model.freezed.dart";

@freezed
sealed class StatusUser with _$StatusUser {
  const factory({required String message, required StatusCode status}) =
      _StatusUser;
}
