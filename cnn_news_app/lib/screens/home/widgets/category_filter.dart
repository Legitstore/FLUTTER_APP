import 'package:cnn_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';

class CategoryFilter extends StatefulWidget {
  // final Function(String) onCategorySelected;



  const CategoryFilter({
    super.key, 
    // required this.onCategorySelected,
  });

  @override
  State<CategoryFilter> createState() => _CategoryFilterState();
}

class _CategoryFilterState extends State<CategoryFilter> {
  final categories = [
    "All",
    "Celebs",
    "Politic",
    "Sport",
    "LifeStyle",
    "Education",
    "Entertainment",
    "World",
    "Fashion&Beauty",
    "Games",
    "Health",
    "Football",
    "Motoring",
    "Travel",
  ];

  String selected = "All";


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((cateFilter) {
          final isActive = cateFilter == selected;

          return Container(
            margin: EdgeInsets.only(bottom: kPadding10, top: kPadding10),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: kOffWhiteColor
                ),
                bottom: BorderSide(
                  color: kOffWhiteColor
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 5, vertical: kPadding10
              ),
              child: TextButton(   
                               
                style: TextButton.styleFrom(
                  backgroundColor: isActive ? kBlueColor : kOffWhiteColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    selected = cateFilter;
                  });
                },
                child: Text(
                  // "All",
                  cateFilter, 
                  style: TextStyle(
                    color: isActive ?kWhiteColor : kGreyColor
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),






      // child: Row(
      //   children: [
          // Padding(
          //   padding: const EdgeInsets.symmetric(
          //     horizontal: kPadding10, vertical: kPadding10
          //   ),
          //   child: TextButton(                  
          //     style: TextButton.styleFrom(
          //       backgroundColor: kBlueColor,
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(6),
          //       ),
          //     ),
          //     onPressed: () {},
          //     child: Text("All", style: TextStyle(color: kWhiteColor)),
          //   ),
          // ),
        // ],
      // ),
    
    );
  }
}






