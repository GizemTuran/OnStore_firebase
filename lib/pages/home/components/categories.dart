import 'package:flutter/material.dart';
import 'package:onstore/constants.dart';
import 'package:onstore/pages/cart/cart_screen.dart';
import 'package:onstore/pages/popular/popular_screen.dart';
import 'package:onstore/pages/products/products_screen.dart';
import 'package:onstore/size_config.dart';

class Categories extends StatelessWidget {
  const Categories({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    void open(String route, [Object? arguments]) =>
        Navigator.pushNamed(context, route, arguments: arguments);

    void comingSoon(String feature) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text("$feature: coming soon")));
    }

    return Padding(
      padding:
          EdgeInsets.symmetric(horizontal: getProportionateScreenWidth(20)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CategoryCard(
              icon: Icons.bolt_rounded,
              text: "Flash Deal",
              press: () => open(PopularScreen.routeName)),
          CategoryCard(
              icon: Icons.receipt_long_rounded,
              text: "Bill",
              press: () => open(CartScreen.rounteName)),
          CategoryCard(
              icon: Icons.sports_esports_rounded,
              text: "Game",
              press: () => open(
                  ProductScreen.routeName, <String>['electronics', 'consoles'])),
          CategoryCard(
              icon: Icons.card_giftcard_rounded,
              text: "Daily Gift",
              press: () => comingSoon("Daily Gift")),
          CategoryCard(
              icon: Icons.grid_view_rounded,
              text: "More",
              press: () => open(ProductScreen.routeName)),
        ],
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    Key? key,
    required this.icon,
    required this.text,
    required this.press,
  }) : super(key: key);

  final IconData icon;
  final String text;
  final GestureTapCallback press;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: press,
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        width: getProportionateScreenWidth(55),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFFA53E), kPrimaryColor],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: kPrimaryColor.withValues(alpha: 0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(icon, size: 28, color: Colors.white),
              ),
            ),
            const SizedBox(height: 8),
            Text(text, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
