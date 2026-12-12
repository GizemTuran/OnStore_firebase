import 'package:flutter/material.dart';
import 'package:onstore/constants.dart';
import 'package:onstore/models/Product.dart';
import 'package:onstore/pages/details/details_screen.dart';

import 'item_card.dart';

/// Ürün ızgarası: yükleniyor, hata ve boş durumlarıyla.
class ProductGrid extends StatelessWidget {
  const ProductGrid({
    Key? key,
    required this.future,
    this.where,
    this.emptyText = "No products yet",
  }) : super(key: key);

  final Future<List<Product>> future;

  /// Yüklenen listeyi her çizimde süzer (arama, favoriler).
  final bool Function(Product)? where;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Product>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(
              child: CircularProgressIndicator(color: kPrimaryColor));
        }
        if (snapshot.hasError) {
          return const Center(child: Text("Couldn't load products"));
        }
        var products = snapshot.data ?? const <Product>[];
        if (where != null) products = products.where(where!).toList();
        if (products.isEmpty) {
          return Center(child: Text(emptyText));
        }
        return GridView.builder(
          padding: const EdgeInsets.all(kDefaultPaddin),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: kDefaultPaddin,
            crossAxisSpacing: kDefaultPaddin,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) => ItemCard(
            product: products[index],
            press: () => Navigator.pushNamed(context, DetailsScreen.routeName,
                arguments: ProductDetailsArguments(product: products[index])),
          ),
        );
      },
    );
  }
}
