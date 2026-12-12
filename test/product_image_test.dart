import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onstore/shared/components/product_image.dart';

Future<void> pump(WidgetTester tester, String? source) async {
  await tester.pumpWidget(MaterialApp(home: ProductImage(source)));
  await tester.pumpAndSettle();
}

void main() {
  final placeholder = find.byIcon(Icons.image_not_supported_outlined);

  testWidgets('shows placeholder when there is no image', (tester) async {
    await pump(tester, null);
    expect(placeholder, findsOneWidget);
  });

  testWidgets('shows placeholder when the asset is missing', (tester) async {
    await pump(tester, 'missing.png');
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pumpAndSettle();
    expect(placeholder, findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
