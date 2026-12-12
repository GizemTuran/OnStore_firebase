import 'package:flutter/material.dart';
import 'package:onstore/core/services/firebase_service.dart';
import 'package:onstore/models/Product.dart';
import 'package:onstore/pages/products/components/product_grid.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key, this.loader}) : super(key: key);

  static String routeName = '/search';

  /// Testlerde Firestore yerine kullanılır.
  final Future<List<Product>> Function()? loader;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final Future<List<Product>> _products =
      widget.loader?.call() ?? FirebaseService.getProductFirestore([]);
  String _query = '';

  bool _matches(Product product) =>
      (product.title ?? '').toLowerCase().contains(_query);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          textInputAction: TextInputAction.search,
          onChanged: (value) =>
              setState(() => _query = value.trim().toLowerCase()),
          decoration: const InputDecoration(
            hintText: "Search Product",
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
        ),
      ),
      body: SafeArea(
        child: ProductGrid(
          future: _products,
          where: _matches,
          emptyText: "No products match your search",
        ),
      ),
    );
  }
}
