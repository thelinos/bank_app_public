import "package:freezed_annotation/freezed_annotation.dart";

part "user_profile.freezed.dart";
part "user_profile.g.dart";

@freezed
abstract class UserProfile with _$UserProfile {
  /// Returns a new [UserProfile] instance.
  const factory UserProfile({
    @JsonKey(name: "id", required: false, includeIfNull: false) String? id,
    @JsonKey(name: "email", required: false, includeIfNull: false)
    String? email,
    @JsonKey(name: "phoneNumber", required: false, includeIfNull: false)
    String? phoneNumber,
    @JsonKey(name: "name", required: false, includeIfNull: false) String? name,
    @JsonKey(name: "emailVerified", required: false, includeIfNull: false)
    bool? emailVerified,
    @JsonKey(name: "phoneVerified", required: false, includeIfNull: false)
    bool? phoneVerified,
    @JsonKey(name: "createdAt", required: false, includeIfNull: false)
    DateTime? createdAt,
    @JsonKey(name: "updatedAt", required: false, includeIfNull: false)
    DateTime? updatedAt,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}
