import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onstore/core/services/authenticationProvider.dart';
import 'package:onstore/pages/login_success/login_success_screen.dart';
import 'package:onstore/shared/components/google_button.dart';
import 'package:provider/provider.dart';

class FakeAuth extends Fake implements AuthenticationProvider {
  FakeAuth(this.response);

  final String response;

  @override
  Future<String> signInWithGoogle() async => response;
}

Future<void> tapGoogle(WidgetTester tester, String response) async {
  await tester.pumpWidget(Provider<AuthenticationProvider>(
    create: (_) => FakeAuth(response),
    child: MaterialApp(
      home: const Scaffold(body: GoogleButton()),
      routes: {
        LoginSuccessScreen.routeName: (_) => const Text('signed in'),
      },
    ),
  ));
  await tester.tap(find.text('Continue with Google'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a successful Google sign-in leaves the form', (tester) async {
    await tapGoogle(tester, 'Success');
    expect(find.text('signed in'), findsOneWidget);
  });

  testWidgets('a failed Google sign-in is shown to the user', (tester) async {
    await tapGoogle(tester, 'Google sign-in was cancelled');
    expect(find.text('Google sign-in was cancelled'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
  });
}
