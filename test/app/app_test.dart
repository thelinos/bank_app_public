import "package:bank_app/features/routes/app_routes.dart";
import "package:bank_app/shared/app/bank_app.dart";
import "package:flutter_test/flutter_test.dart";
import "package:get_it/get_it.dart";

void main() {
  setUp(() {
    if (!GetIt.I.isRegistered<AppRoutes>()) {
      GetIt.I.registerSingleton<AppRoutes>(AppRoutes());
    }
  });

  group("App", () {
    testWidgets("renders Bank App", (tester) async {
      await tester.pumpWidget(const BankApp());
      expect(find.byType(BankApp), findsOneWidget);
    });
  });
}
