import 'package:test/test.dart';
import 'package:kennedy_mega_bank_api/kennedy_mega_bank_api.dart';


/// tests for AccountsApi
void main() {
  final instance = KennedyMegaBankApi().getAccountsApi();

  group(AccountsApi, () {
    // Create a checking or savings account
    //
    // Creates an account with zero balance for the authenticated user. `currency` must be a supported ISO 4217 code (defaults to USD); amounts are tracked in that currency's minor units.
    //
    //Future<AccountEnvelope> accountsPost(CreateAccountRequest createAccountRequest) async
    test('test accountsPost', () async {
      // TODO
    });

  });
}
