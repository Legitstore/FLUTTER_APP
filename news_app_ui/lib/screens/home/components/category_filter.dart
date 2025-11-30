import 'package:flutter/material.dart';
import 'package:news_app_ui/widgets/constants.dart';



class CategoryFilter extends StatefulWidget {
  const CategoryFilter({super.key});

  @override
  State<CategoryFilter> createState() => _CategoryFilterState();
}

class _CategoryFilterState extends State<CategoryFilter> {
  final categories = [
    "All",
    "Politic",
    "Sport",
    "Education",
    "World",
    "Technology"
  ];

  String selected = "All";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((cat) {
          final isActive = cat == selected;

          return Padding(
            padding: const EdgeInsets.only(right: 9),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: isActive ? kPrimaryColor : kTextLightColor,
              ),
              onPressed: () {
                setState(() {
                  selected = cat;
                });
              },
              child: Text(
                cat,
                style: TextStyle(
                  color: isActive ? kWhiteColor : kGreyColor,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
