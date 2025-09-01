import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
// import 'package:flutter_testing_app/main.dart' as app;
import 'package:testing/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Login berhasil dengan input benar', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key("emailField")), "test@example.com");
    await tester.enterText(find.byKey(const Key("passwordField")), "123456");
    await tester.tap(find.byKey(const Key("loginButton")));
    await tester.pumpAndSettle();

    expect(find.text("Login Berhasil"), findsOneWidget);
  });

  testWidgets('Login gagal dengan input salah', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key("emailField")), "wrong@example.com");
    await tester.enterText(find.byKey(const Key("passwordField")), "wrongpass");
    await tester.tap(find.byKey(const Key("loginButton")));
    await tester.pumpAndSettle();

    expect(find.text("Login Gagal"), findsOneWidget);
  });
}
