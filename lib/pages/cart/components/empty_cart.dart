import 'package:flutter/material.dart';
import 'package:onstore/constants.dart';
import 'package:onstore/pages/products/products_screen.dart';

class EmptyCart extends StatelessWidget {
  const EmptyCart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(kDefaultPaddin),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 48,
              backgroundColor: kPrimaryLightColor,
              child: Icon(Icons.shopping_bag_outlined,
                  size: 44, color: kPrimaryColor),
            ),
            const SizedBox(height: kDefaultPaddin),
            Text("Your cart is empty",
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text("Products you add will appear here.",
                textAlign: TextAlign.center),
            const SizedBox(height: kDefaultPaddin),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: kPrimaryColor),
              onPressed: () => Navigator.pushReplacementNamed(
                  context, ProductScreen.routeName),
              child: const Text("Start shopping"),
            ),
          ],
        ),
      ),
    );
  }
}
