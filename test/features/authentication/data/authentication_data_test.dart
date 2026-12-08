import "dart:convert";
import "dart:io";

// import "package:bank_app/features/authentication/data/authentication_data.dart";
import "package:flutter_test/flutter_test.dart";
import "package:kennedy_mega_bank_api/kennedy_mega_bank_api.dart"
    show KennedyMegaBankApi;

void main() {
  group("AuthenticationData.getCurrentUser", () {
    late HttpServer server;
    late KennedyMegaBankApi api;
    // late String requestMethod;
    // late String requestPath;

    setUp(() async {
      server = (await HttpServer.bind(InternetAddress.loopbackIPv4, 0))
      ..listen((request) async {
        // requestMethod = request.method;
        // requestPath = request.uri.path;
        request.response
          ..statusCode = HttpStatus.ok
          ..headers.contentType = ContentType.json
          ..write(
            jsonEncode({
              "message": "User retrieved successfully",
              "status": 1,
              "user": {"id": "user-1", "email": "user@example.test"},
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

    // test("fetches the current user from the regular endpoint", () async {
    //   final userEnvelope = await AuthenticationData(api: api).getCurrentUser();

    //   expect(requestMethod, "GET");
    //   expect(requestPath, "/authentication/me");
    //   expect(userEnvelope?.message, "User retrieved successfully");
    //   expect((userEnvelope?.user as Map)["id"], "user-1");
    // });
  });
}
