import 'package:flutter/material.dart';
import 'package:onstore/core/services/firebase_service.dart';
import 'package:onstore/pages/home/components/special_offer_card.dart';
import 'package:onstore/pages/products/products_screen.dart';
import 'package:onstore/size_config.dart';

import 'special_title.dart';

class SpecialOffers extends StatefulWidget {
  const SpecialOffers({
    Key? key,
  }) : super(key: key);

  @override
  State<SpecialOffers> createState() => _SpecialOffersState();
}

class _SpecialOffersState extends State<SpecialOffers> {
  final _electronics = FirebaseService.getProductCount("electronics");
  final _fashion = FirebaseService.getProductCount("fashion");

  void _open(List<String> path) =>
      Navigator.pushNamed(context, ProductScreen.routeName, arguments: path);

  /// Sayı yüklenemezse kart sayısız gösterilir.
  Widget _card(String name, String image, Future<int> count) {
    return FutureBuilder<int>(
      future: count,
      builder: (context, snapshot) => SpecialOfferCard(
        image: image,
        category: name,
        numOfBrands: snapshot.data,
        press: () => _open([name.toLowerCase()]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle(text: "Categories", press: () => _open(const [])),
        SizedBox(height: getProportionateScreenHeight(20)),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.only(right: getProportionateScreenWidth(20)),
          child: Row(
            children: [
              _card("Electronics", "assets/images/Image Banner 2.png",
                  _electronics),
              _card("Fashion", "assets/images/Image Banner 3.png", _fashion),
            ],
          ),
        ),
      ],
    );
  }
}
