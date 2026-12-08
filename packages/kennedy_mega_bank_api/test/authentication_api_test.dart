import "dart:convert";
import "dart:io";

import "package:kennedy_mega_bank_api/kennedy_mega_bank_api.dart";
import "package:test/test.dart";

void main() {
  late HttpServer server;
  late KennedyMegaBankApi api;
  late String requestMethod;
  late String requestPath;
  late String requestBody;

  setUp(() async {
    server = (await HttpServer.bind(InternetAddress.loopbackIPv4, 0))
      ..listen((request) async {
        requestMethod = request.method;
        requestPath = request.uri.path;
        requestBody = utf8.decode(
          await request.fold<List<int>>(
            [],
            (body, chunk) => body..addAll(chunk),
          ),
        );

        request.response
          ..statusCode = HttpStatus.created
          ..headers.contentType = ContentType.json
          ..write(
            jsonEncode({
              "message": "User created",
              "status": 1,
              "id": "user-1",
              "emailVerified": false,
              "email": "test@emailtest.com",
            }),
          );
        await request.response.close();
      });

    api = KennedyMegaBankApi(
      basePathOverride: "http://${server.address.address}:${server.port}",
    );
  });

  tearDown(() async {
    api.dio.close(force: true);
    await server.close(force: true);
  });

  group(AuthenticationApi, () {
    test(
      "authenticationCreateUserPost sends the request and parses response",
      () async {
        final response = await api
            .getAuthenticationApi()
            .authenticationCreateUserPost(
              emailPasswordRequest: const EmailPasswordRequest(
                email: "test@emailtest.com",
                password: "test1234567890",
              ),
            );

        expect(requestMethod, "POST");
        expect(requestPath, "/authentication/create-user");
        expect(jsonDecode(requestBody), {
          "email": "test@emailtest.com",
          "password": "test1234567890",
        });
        expect(response.data?.id, "user-1");
        expect(response.data?.email, "test@emailtest.com");
      },
    );

    test("authenticationForgotPasswordPost", () {});
    test("authenticationGoogleCallbackGet", () {});
    test("authenticationGoogleGet", () {});
    test("authenticationLoginPost", () {});
    test("authenticationLogoutPost", () {});
    test("authenticationMeGet", () {});
    test("authenticationPhoneSendOtpPost", () {});
    test("authenticationPhoneVerifyOtpPost", () {});
    test("authenticationRefreshPost", () {});
    test("authenticationResetPasswordPost", () {});
    test("authenticationSendVerificationEmailPost", () {});
    test("authenticationVerifyEmailGet", () {});
  });
}
