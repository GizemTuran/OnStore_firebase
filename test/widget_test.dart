import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onstore/constants.dart';
import 'package:onstore/pages/sign_up/components/sign_up_form.dart';
import 'package:onstore/size_config.dart';

Future<void> pumpForm(WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(
    home: Builder(builder: (context) {
      SizeConfig().init(context);
      return Scaffold(body: SingleChildScrollView(child: SignUpForm()));
    }),
  ));
}

Future<void> submit(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Continue'));
  await tester.tap(find.text('Continue'));
  await tester.pump();
}

void main() {
  testWidgets('sign up shows error when passwords do not match',
      (WidgetTester tester) async {
    await pumpForm(tester);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'user@example.com');
    await tester.enterText(fields.at(1), 'password123');
    await tester.enterText(fields.at(2), 'different123');
    await submit(tester);

    expect(find.text(kMatchPassError), findsOneWidget);
  });

  testWidgets('sign up shows error when password is too short',
      (WidgetTester tester) async {
    await pumpForm(tester);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'user@example.com');
    await tester.enterText(fields.at(1), 'short');
    await tester.enterText(fields.at(2), 'short');
    await submit(tester);

    expect(find.text(kShortPassError), findsOneWidget);
  });
}
