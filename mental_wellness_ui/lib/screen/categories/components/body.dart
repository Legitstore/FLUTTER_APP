import 'package:flutter/material.dart';
import 'package:mental_wellness_ui/constants.dart';
import 'package:mental_wellness_ui/screen/categories/cate_final/categories.dart';
import 'package:mental_wellness_ui/screen/categories/components/category_card.dart';
import 'package:mental_wellness_ui/screen/categories/components/consultant_card.dart';
import 'package:mental_wellness_ui/screen/home/components/custom_header.dart';
import 'package:mental_wellness_ui/screen/home/components/custom_search_bar.dart';
import 'package:mental_wellness_ui/screen/home/components/feelings.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //? header with the username
        CustomHeader(),
        SizedBox(height: 5),

        // ? SEARCH BAR AREA
        CustomSearchBar(),
        SizedBox(height: 20),

        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: kWhiteColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(top: kDefaultPadding),
                  child: SizedBox(
                    
                    height: 30,
                    child: HowYouFeel(label: "Category", color: kOffBlackColor),
                  ),
                ),
                SizedBox(height: 7),

                // ? Category card
                Padding(
                  padding: const EdgeInsets.only(
                    left: kDefaultPadding, 
                    right: kDefaultPadding,
                    bottom: kDefaultFontSize
                  ),
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 0,
                      childAspectRatio: 2.2,
                    ),
                    itemCount: categories.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return CategoryCard(
                        color: categories[index]["color"],
                        label: categories[index]["label"],
                      );
                    },
                  ),
                ),








                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
                //   child: GridView.count(
                //     crossAxisCount: 2, // 2 per row
                //     mainAxisSpacing: 8, // space vertically
                //     crossAxisSpacing: 8, // space horizontally
                //     childAspectRatio: 1.9,
                //     shrinkWrap: true, // adjust height ratio if needed
                //     children: const [
                //       CategoryCard(
                //         color: Colors.purpleAccent,
                //         label: "Relationship",
                //       ),
                //       CategoryCard(
                //         color: Colors.blueAccent,
                //         label: "Career",
                //       ),
                //       CategoryCard(
                //         color: Colors.orangeAccent,
                //         label: "Education",
                //       ),
                //       CategoryCard(
                //         color: Colors.pinkAccent,
                //         label: "Other",
                //       ),
                //     ],
                //   ),
                // ),





                SizedBox(
                  height: 50,
                  child: HowYouFeel(label: "Consultant", color: kOffBlackColor),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: kDefaultPadding,
                        vertical: 10,
                      ),

                      child: Column(
                        children: [
                          ListView(
                            shrinkWrap: true,
                            children: [

                              ConsultantCard(
                                image: 'assets/images/avatar2.png',
                                title: "Bobby Singer",
                                label: "Education",
                                isPrimary: true,
                              ),

                              ConsultantCard(
                                image: 'assets/images/avatar.jpg',
                                title: "Dean Winchester",
                                label: "Tutor",
                              ),
                              
                            ],
                          ),

                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
















