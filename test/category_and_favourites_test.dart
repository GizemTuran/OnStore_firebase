import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onstore/models/Favorites.dart';
import 'package:onstore/models/Product.dart';
import 'package:onstore/models/ProductFilter.dart';
import 'package:onstore/pages/products/components/categories.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('leaf selection keeps sibling tabs and back walks up', () {
    final filter = ProductFilterProvider()..open(['electronics']);
    expect(filter.options, ['consoles', 'tvs', 'phones', 'misc']);

    filter.select('consoles');
    filter.select('tvs');
    expect(filter.filter, ['electronics', 'tvs']);
    expect(filter.selected, 'tvs');
    expect(filter.options, contains('consoles'));

    filter.back();
    filter.back();
    expect(filter.isRoot, isTrue);
  });

  test('unknown names in the initial path are ignored', () {
    final filter = ProductFilterProvider()..open(['fashion', 'nope']);
    expect(filter.filter, ['fashion']);
  });

  testWidgets('category tabs do not overflow with large text', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(2)),
        child: Scaffold(
          body: Column(children: [
            Categories(
              categories: const ['fashion', 'electronics'],
              selected: null,
              onSelected: (_) {},
            ),
          ]),
        ),
      ),
    ));
    expect(tester.takeException(), isNull);
  });

  test('favourites toggle and are stored', () async {
    SharedPreferences.setMockInitialValues({});
    final product = Product(id: '1', title: 'Ball', isFavourite: true);
    final favourites = FavoritesModel();

    await favourites.toggle(product);
    expect(favourites.isFavourite(product), isFalse);

    final reloaded = FavoritesModel();
    await Future<void>.delayed(Duration.zero);
    expect(reloaded.isFavourite(product), isFalse);
  });
}
