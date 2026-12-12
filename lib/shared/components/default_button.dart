import 'package:flutter/material.dart';
import 'package:onstore/constants.dart';
import 'package:onstore/size_config.dart';

class DefaultButton extends StatelessWidget {
  const DefaultButton({
    Key? key,
    required this.text,
    required this.press,
  }) : super(key: key);
  final String text;
  final Function press;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: getProportionateScreenHeight(56),
      child: FilledButton(
          onPressed: press as void Function()?,
          style: FilledButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: kPrimaryColor,
              elevation: 3,
              shadowColor: kPrimaryColor.withValues(alpha: 0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              )),
          child: Text(
            text,
            style: TextStyle(
                fontSize: getProportionateScreenWidth(18),
                fontWeight: FontWeight.w700),
          )),
    );
  }
}
