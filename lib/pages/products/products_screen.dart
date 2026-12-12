import 'package:flutter/material.dart';
import 'package:onstore/pages/products/components/body.dart';

class ProductScreen extends StatelessWidget {
  static String routeName = '/products';

  @override
  Widget build(BuildContext context) {
    final path = ModalRoute.of(context)?.settings.arguments as List<String>?;
    return Scaffold(
      body: Body(initialPath: path ?? const []),
    );
  }
}
