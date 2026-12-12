import 'package:flutter/material.dart';
import 'package:onstore/core/utils/string_process.dart';

import '../../../constants.dart';

/// Yatay kategori sekmeleri. Yükseklik içeriğe göre belirlenir.
class Categories extends StatelessWidget {
  const Categories({
    Key? key,
    required this.categories,
    required this.selected,
    required this.onSelected,
  }) : super(key: key);

  final List<String> categories;
  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
          horizontal: kDefaultPaddin, vertical: 8),
      child: Row(
        children: [
          for (final category in categories)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(category.capitalize()),
                selected: category == selected,
                onSelected: (_) => onSelected(category),
                showCheckmark: false,
                selectedColor: kPrimaryColor,
                backgroundColor: const Color(0xFFF5F6F9),
                side: BorderSide.none,
                shape: const StadiumBorder(),
                labelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: category == selected ? Colors.white : kTextColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
