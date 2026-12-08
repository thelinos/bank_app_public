import 'package:test/test.dart';
import 'package:kennedy_mega_bank_api/kennedy_mega_bank_api.dart';


/// tests for AccountDetailsApi
void main() {
  final instance = KennedyMegaBankApi().getAccountDetailsApi();

  group(AccountDetailsApi, () {
    // Set the user's name (first submission only)
    //
    // Stores first/middle/surname on the `UserCredential` record. Fails with 400 if a name was already provided — use `/update-name` afterwards.
    //
    //Future<UserEnvelope> accountDetailsCollectNamePost(NameRequest nameRequest) async
    test('test accountDetailsCollectNamePost', () async {
      // TODO
    });

    // Set the user's profile picture (first submission only)
    //
    // Stores an image URL/base64 string on `UserCredential`. Fails if a picture was already provided — use `/update-profile-picture` afterwards.
    //
    //Future<UserEnvelope> accountDetailsCollectProfilePicturePost(ProfilePictureRequest profilePictureRequest) async
    test('test accountDetailsCollectProfilePicturePost', () async {
      // TODO
    });

    // Update one or more name fields
    //
    // Partial update — only provided fields are changed. At least one of firstName/middleName/surname must be present; each must be ≥2 chars.
    //
    //Future<UserEnvelope> accountDetailsUpdateNamePatch(NameUpdateRequest nameUpdateRequest) async
    test('test accountDetailsUpdateNamePatch', () async {
      // TODO
    });

    // Update the user's profile picture
    //
    //Future<UserEnvelope> accountDetailsUpdateProfilePicturePatch(ProfilePictureRequest profilePictureRequest) async
    test('test accountDetailsUpdateProfilePicturePatch', () async {
      // TODO
    });

  });
}
