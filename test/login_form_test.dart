import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing/widgets/login_form.dart';

void main() {
  testWidgets('Form login tampil dengan benar', (WidgetTester tester) async {
    await tester.pumpWidget(LoginForm());

    // cek apakah field dan button ada
    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(find.byKey(const Key('passwordField')), findsOneWidget);
    expect(find.byKey(const Key('loginButton')), findsOneWidget);

    // isi field
    await tester.enterText(find.byKey(const Key('emailField')), 'test@example.com');
    await tester.enterText(find.byKey(const Key('passwordField')), '123456');
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pump();

    // cek apakah button ditekan
    expect(find.text("Login"), findsOneWidget);
  });
}
