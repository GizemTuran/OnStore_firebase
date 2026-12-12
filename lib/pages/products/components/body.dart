import 'package:flutter/material.dart';
import 'package:onstore/core/services/firebase_service.dart';
import 'package:onstore/core/utils/string_process.dart';
import 'package:onstore/models/Product.dart';
import 'package:onstore/models/ProductFilter.dart';
import 'package:onstore/pages/home/components/home_header.dart';
import 'package:onstore/size_config.dart';
import 'package:provider/provider.dart';

import 'categories.dart';
import 'product_grid.dart';

class Body extends StatefulWidget {
  const Body({Key? key, this.initialPath = const []}) : super(key: key);

  final List<String> initialPath;

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  late Future<List<Product>> _products;

  @override
  void initState() {
    super.initState();
    context.read<ProductFilterProvider>().open(widget.initialPath);
    _load();
  }

  void _load() {
    _products = FirebaseService.getProductFirestore(
        context.read<ProductFilterProvider>().filter);
  }

  @override
  Widget build(BuildContext context) {
    final filter = context.watch<ProductFilterProvider>();

    void back() {
      filter.back();
      setState(_load);
    }

    return PopScope(
      canPop: filter.isRoot,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) back();
      },
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: getProportionateScreenWidth(20)),
            const HomeHeader(),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
              child: Row(
                children: [
                  IconButton(
                      onPressed: () =>
                          filter.isRoot ? Navigator.pop(context) : back(),
                      icon: const Icon(Icons.arrow_back_rounded)),
                  Text(
                      filter.title.isEmpty
                          ? "Categories"
                          : filter.title.capitalize(),
                      style: Theme.of(context).textTheme.headlineSmall),
                ],
              ),
            ),
            Categories(
              categories: filter.options,
              selected: filter.selected,
              onSelected: (name) {
                filter.select(name);
                setState(_load);
              },
            ),
            Expanded(child: ProductGrid(future: _products)),
          ],
        ),
      ),
    );
  }
}
