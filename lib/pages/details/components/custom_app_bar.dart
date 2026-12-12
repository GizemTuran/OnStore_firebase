import "package:flutter/material.dart";
import 'package:onstore/pages/home/home_page.dart';
import 'package:onstore/shared/components/rounded_icon_btn.dart';

class CustomAppBar extends StatelessWidget {
  final double rating;

  CustomAppBar({required this.rating});
  @override
  Size get preferredSize => Size.fromHeight(AppBar().preferredSize.height);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(10, 10, 20, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              child: Padding(
                padding: EdgeInsets.zero,
                child: Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.black,
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(
                  backgroundColor: Colors.white, shape: CircleBorder()),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Row(children: [
                Text(
                  rating.toString(),
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(
                  width: 5,
                ),
                const Icon(Icons.star_rounded,
                    size: 18, color: Color(0xFFFFB400)),
              ]),
            )
          ],
        ),
      ),
    );
  }
}
