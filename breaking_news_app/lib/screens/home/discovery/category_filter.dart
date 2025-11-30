import 'package:breaking_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';

class CategoryFilter extends StatefulWidget {
  final Function(String) onCategorySelected;

  const CategoryFilter({super.key, required this.onCategorySelected});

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
    "Tech"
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
                backgroundColor: isActive ? kBlueColor : kLightGreyColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                setState(() {
                  selected = cat;
                });

                // SEND selected category to parent
                widget.onCategorySelected(cat);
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

























// import 'package:breaking_news_app/widgets/constants.dart';
// import 'package:flutter/material.dart';

// class CategoryFilter extends StatefulWidget {
//   const CategoryFilter({super.key});

//   @override
//   State<CategoryFilter> createState() => _CategoryFilterState();
// }

// class _CategoryFilterState extends State<CategoryFilter> {
//   final categories = [
//     "All",
//     "Politic",
//     "Sport",
//     "Education",
//     "World",
//     "Technology"
//   ];

//   String selected = "All";

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: Row(
//         children: categories.map((cat) {
//           final isActive = cat == selected;

//           return Padding(
//             padding: const EdgeInsets.only(right: 9),
//             child: TextButton(
//               style: TextButton.styleFrom(
//                 backgroundColor: isActive ? kBlueColor : kLightGreyColor,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6))
//               ),
//               onPressed: () {
//                 setState(() {
//                   selected = cat;
//                 });
//               },
//               child: Text(
//                 cat,
//                 style: TextStyle(
//                   color: isActive ? kWhiteColor : kGreyColor,
//                 ),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
// }

