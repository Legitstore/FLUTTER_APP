import 'package:flutter/material.dart';
import 'package:mental_wellness_ui/constants.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 70,
          width: 150,
          padding: EdgeInsets.all(kDefaultPadding),
          decoration: BoxDecoration(
            color: color,
            // color: kPrimaryColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 10),
                blurRadius: 7,
                color: kPrimaryColor.withOpacity(0.1),
              ),
            ],
          ),
          child: Center(
            child: Text(
              label,
              // "Relationship",
              style: TextStyle(color: kWhiteColor, fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }
}










