import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:onstore/size_config.dart';

class SocalCard extends StatelessWidget {
  const SocalCard({
    Key? key,
    required this.icon,
    required this.press,
  }) : super(key: key);

  final String icon;
  final Function press;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.symmetric(horizontal: getProportionateScreenWidth(8)),
      child: OutlinedButton(
        onPressed: press as void Function()?,
        style: OutlinedButton.styleFrom(
          fixedSize: const Size(56, 48),
          minimumSize: const Size(56, 48),
          padding: const EdgeInsets.all(13),
          side: const BorderSide(color: Color(0xFFE6E8EE)),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
        ),
        child: SvgPicture.asset(icon),
      ),
    );
  }
}
