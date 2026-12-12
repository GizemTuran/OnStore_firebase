import 'package:flutter/material.dart';
import 'package:onstore/constants.dart';
import 'package:onstore/pages/search/search_screen.dart';

/// Dokununca arama ekranını açan alan.
class SearchField extends StatelessWidget {
  const SearchField({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: kSecondaryColor.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () => Navigator.pushNamed(context, SearchScreen.routeName),
        child: const SizedBox(
          height: 50,
          child: Row(
            children: [
              SizedBox(width: 14),
              Icon(Icons.search_rounded),
              SizedBox(width: 8),
              Expanded(
                child: Text("Search Product",
                    maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
