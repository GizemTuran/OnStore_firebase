import 'package:flutter/material.dart';
import 'package:onstore/core/services/firebase_service.dart';
import 'package:onstore/models/Product.dart';
import 'package:onstore/pages/products/components/product_grid.dart';

class PopularScreen extends StatefulWidget {
  static String routeName = '/popular';

  @override
  State<PopularScreen> createState() => _PopularScreenState();
}

class _PopularScreenState extends State<PopularScreen> {
  final Future<List<Product>> _products = FirebaseService.getPopProducts().then(
      (all) => all.where((product) => product.isPopular == true).toList());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Popular Products")),
      body: SafeArea(child: ProductGrid(future: _products)),
    );
  }
}
