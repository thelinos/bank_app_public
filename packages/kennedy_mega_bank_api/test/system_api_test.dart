import "dart:convert";
import "dart:io";

import "package:kennedy_mega_bank_api/kennedy_mega_bank_api.dart";
import "package:test/test.dart";

void main() {
  late HttpServer server;
  late KennedyMegaBankApi api;
  late String requestMethod;
  late String requestPath;

  setUp(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      requestMethod = request.method;
      requestPath = request.uri.path;
      request.response
        ..statusCode = HttpStatus.ok
        ..headers.contentType = ContentType.json
        ..write(
          jsonEncode({
            "status": "ok",
            "environment": "development",
            "database": "SQLite",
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

  group(SystemApi, () {
    test(
      "healthGet requests the health endpoint and parses its response",
      () async {
        final response = await api.getSystemApi().healthGet();

        expect(requestMethod, "GET");
        expect(requestPath, "/health");
        expect(response.data?.status, "ok");
        expect(response.data?.environment, "development");
        expect(
          response.data?.database,
          HealthGet200ResponseDatabaseEnum.sQLite,
        );
      },
    );
  });
}
