import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onstore/models/Cart.dart';
import 'package:onstore/models/Favorites.dart';
import 'package:onstore/models/Product.dart';
import 'package:onstore/pages/cart/components/body.dart';
import 'package:onstore/pages/favourites/favourites_screen.dart';
import 'package:onstore/pages/search/search_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Product product(String id, String title, {bool favourite = false}) => Product(
    id: id, title: title, price: 1, images: [], isFavourite: favourite);

Future<List<Product>> load() async => [
      product('1', 'Blue Skirt'),
      product('2', 'Headset', favourite: true),
    ];

Future<void> pump(WidgetTester tester, Widget child) async {
  SharedPreferences.setMockInitialValues({});
  await tester.pumpWidget(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => FavoritesModel()),
      ChangeNotifierProvider(create: (_) => CartModel()),
    ],
    child: MaterialApp(home: child),
  ));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('search filters by title, ignoring case', (tester) async {
    await pump(tester, const SearchScreen(loader: load));
    await tester.enterText(find.byType(TextField), 'SKIRT');
    await tester.pump();
    expect(find.text('Blue Skirt'), findsOneWidget);
    expect(find.text('Headset'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pump();
    expect(find.text('No products match your search'), findsOneWidget);
  });

  testWidgets('favourites screen lists only favourites', (tester) async {
    await pump(tester, const FavouritesScreen(loader: load));
    expect(find.text('Headset'), findsOneWidget);
    expect(find.text('Blue Skirt'), findsNothing);
  });

  testWidgets('empty cart explains itself', (tester) async {
    await pump(tester, Scaffold(body: Body(dismiss: (_) {})));
    expect(find.text('Your cart is empty'), findsOneWidget);
    expect(find.text('Start shopping'), findsOneWidget);
  });
}
