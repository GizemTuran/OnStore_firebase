import 'package:flutter/material.dart';
import 'package:onstore/core/services/firebase_service.dart';
import 'package:onstore/models/Favorites.dart';
import 'package:onstore/models/Product.dart';
import 'package:onstore/pages/products/components/product_grid.dart';
import 'package:provider/provider.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({Key? key, this.loader}) : super(key: key);

  static String routeName = '/favourites';

  /// Testlerde Firebase yerine kullanılır.
  final Future<List<Product>> Function()? loader;

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  late final Future<List<Product>> _products =
      widget.loader?.call() ?? _loadAll();

  /// Kalp hem katalogda (Firestore) hem popüler ürünlerde (Realtime
  /// Database) bulunduğu için ikisi birleştirilir.
  static Future<List<Product>> _loadAll() async {
    final lists = await Future.wait([
      FirebaseService.getProductFirestore([]),
      FirebaseService.getPopProducts(),
    ]);
    final unique = <String, Product>{
      for (final product in lists.expand((list) => list))
        '${product.id}|${product.title}': product,
    };
    return unique.values.toList();
  }

  @override
  Widget build(BuildContext context) {
    final favourites = context.watch<FavoritesModel>();
    return Scaffold(
      appBar: AppBar(title: const Text("Favourites")),
      body: SafeArea(
        child: ProductGrid(
          future: _products,
          where: favourites.isFavourite,
          emptyText: "No favourites yet",
        ),
      ),
    );
  }
}
