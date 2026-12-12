import 'package:flutter/material.dart';
import 'package:onstore/constants.dart';
import 'package:onstore/core/services/firebase_service.dart';
import 'package:onstore/models/Product.dart';
import 'package:onstore/pages/home/components/special_title.dart';
import 'package:onstore/pages/popular/popular_screen.dart';
import 'package:onstore/shared/components/product_card.dart';
import 'package:onstore/size_config.dart';

class PopularProducts extends StatefulWidget {
  @override
  State<PopularProducts> createState() => _PopularProductsState();
}

class _PopularProductsState extends State<PopularProducts> {
  final Future<List<Product>> _products = FirebaseService.getPopProducts().then(
      (all) => all.where((product) => product.isPopular == true).toList());

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle(
            text: "Popular Products",
            press: () =>
                Navigator.pushNamed(context, PopularScreen.routeName)),
        SizedBox(height: getProportionateScreenWidth(20)),
        SizedBox(
          height: getProportionateScreenWidth(230),
          child: FutureBuilder<List<Product>>(
            future: _products,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(
                    child: CircularProgressIndicator(color: kPrimaryColor));
              }
              if (snapshot.hasError) {
                return const Center(child: Text("Couldn't load products"));
              }
              final products = snapshot.data ?? const <Product>[];
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                padding:
                    EdgeInsets.only(right: getProportionateScreenWidth(20)),
                itemCount: products.length,
                itemBuilder: (context, index) =>
                    ProductCard(product: products[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
