import 'package:flutter/material.dart';
import 'package:onstore/constants.dart';
import 'package:onstore/shared/components/product_image.dart';
import 'package:onstore/models/Product.dart';
import 'package:onstore/pages/details/details_screen.dart';
import 'package:onstore/size_config.dart';
import 'package:onstore/models/Favorites.dart';
import 'package:provider/provider.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    Key? key,
    this.width = 140,
    this.aspectRetio = 1.02,
    required this.product,
  }) : super(key: key);

  final double width, aspectRetio;
  final Product product;

  @override
  Widget build(BuildContext context) {
    final favourite = context.watch<FavoritesModel>().isFavourite(product);
    return Padding(
      padding: EdgeInsets.only(left: getProportionateScreenWidth(20)),
      child: SizedBox(
        width: getProportionateScreenWidth(width),
        child: GestureDetector(
          onTap: () => Navigator.pushNamed(context, DetailsScreen.routeName,
              arguments: ProductDetailsArguments(product: product)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1.02,
                child: Container(
                    padding: EdgeInsets.all(getProportionateScreenWidth(20)),
                    decoration: BoxDecoration(
                      color: kSecondaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                        child: ProductImage((product.images?.isEmpty ?? true) ? null : product.images!.first))),
              ),
              const SizedBox(height: 10),
              Container(
                height: 35,
                child: Text(
                  product.title!,
                  style: TextStyle(color: Colors.black),
                  maxLines: 2,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "\$${product.price}",
                    style: TextStyle(
                      fontSize: getProportionateScreenWidth(18),
                      fontWeight: FontWeight.w600,
                      color: kPrimaryColor,
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(50),
                    onTap: () => context.read<FavoritesModel>().toggle(product),
                    child: Container(
                      height: getProportionateScreenWidth(28),
                      width: getProportionateScreenWidth(28),
                      decoration: BoxDecoration(
                        color: favourite
                            ? kPrimaryColor.withOpacity(0.15)
                            : kSecondaryColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        favourite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: getProportionateScreenWidth(16),
                        color: favourite
                            ? const Color(0xFFFF4848)
                            : const Color(0xFF8B8E99),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}