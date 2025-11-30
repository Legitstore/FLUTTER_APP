import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:new_mental_wellness_ui/widgets/constants.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kDefaultPadding + 5,
                vertical: kDefaultPadding,
              ),

              child: Column(
                children: [
                  // ? CUSTOM HEADER WITH NAME TAG
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hi, EasyTech!",
                            style: TextStyle(
                              color: kWhiteColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          Text(
                            "7 Nov 2025",
                            style: TextStyle(
                              color: kWhiteColor.withOpacity(.5),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: kPrimaryLightColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          MdiIcons.bell,
                          color: kWhiteColor,
                          size: 18,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 15),

                  //? CUSTOM SEARCH BAR AREA
                  Container(
                    alignment: Alignment.center,
                    height: 45,
                    padding: EdgeInsets.symmetric(
                      horizontal: kDefaultPadding / 2,
                    ),
                    decoration: BoxDecoration(
                      color: kPrimaryLightColor,
                      borderRadius: BorderRadius.circular(8),
                    ),

                    child: TextField(
                      style: TextStyle(color: kWhiteColor),
                      decoration: InputDecoration(
                        hintText: "Search",
                        prefixIcon: Icon(
                          PhosphorIconsRegular.magnifyingGlass,
                          color: kWhiteColor,
                          size: 24,
                        ),
                        prefixIconConstraints: BoxConstraints(
                          minHeight: 0,
                          minWidth: 0,
                        ),
                        hintStyle: TextStyle(color: kWhiteColor),
                        border: InputBorder.none,
                      ),
                    ),
                  ),

                  
                ],
              ),
            ),

            SizedBox(height: 5),

            //? EXPANDED CONTAINER
            Expanded(
              child: Container(
                padding: EdgeInsets.only(
                  left: kDefaultPadding,
                  right: kDefaultPadding,
                  top: kDefaultPadding / 3,
                ),

                decoration: BoxDecoration(
                  color: kWhiteColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),

                child: Column(
                  children: [
                    //? CUSTOM REUSEABLE HEADER TITLE CATEGORY
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Category",
                          style: TextStyle(
                            color: kOffBlackColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            MdiIcons.dotsHorizontal,
                            color: kOffBlackColor,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    // ? CATEGORY CARD
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 160 / 70,

                      children: [
                        Container(
                          height: 70,
                          // width: 160,
                          decoration: BoxDecoration(
                            color: Colors.deepPurpleAccent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              "Relationship",
                              style: TextStyle(
                                color: kWhiteColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        Container(
                          height: 70,
                          // width: 160,
                          decoration: BoxDecoration(
                            color: Colors.blueAccent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              "Career",
                              style: TextStyle(
                                color: kWhiteColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          height: 70,
                          // width: 160,
                          decoration: BoxDecoration(
                            color: Colors.orangeAccent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              "Education",
                              style: TextStyle(
                                color: kWhiteColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        Container(
                          height: 70,
                          // width: 160,
                          decoration: BoxDecoration(
                            color: Colors.pinkAccent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              "Other",
                              style: TextStyle(
                                color: kWhiteColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 5),

                    //? CUSTOM REUSEABLE HEADER TITLE CONSULTANT
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Consultant",
                          style: TextStyle(
                            color: kOffBlackColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            MdiIcons.dotsHorizontal,
                            color: kOffBlackColor,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    //? EXERCISES CARD SECTION
                    Expanded(
                      child: SingleChildScrollView(
                        child: ListView(
                          shrinkWrap: true,
                          children: [
                            // ! THE CARD FOR CATEGORY
                            Container(
                              margin: EdgeInsets.only(bottom: 10),
                              padding: EdgeInsets.all(kDefaultPadding - 9),
                              decoration: BoxDecoration(
                                color: kWhiteColor,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Colors.black26.withOpacity(.2),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    offset: Offset(0, -5),
                                    blurRadius: 55,
                                    color: kPrimaryColor.withOpacity(.2),
                                  ),
                                ],
                              ),

                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(2),
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: Colors.green,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: Image.asset(
                                            "assets/images/avatar2.png",
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 10),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Bobby Singer",
                                            style: TextStyle(
                                              color: kOffBlackColor,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                          Text(
                                            "Education",
                                            style: TextStyle(
                                              color: kOffBlackColor.withOpacity(
                                                .5,
                                              ),
                                              fontSize: 10,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  // Icon(
                                  //   MdiIcons.dotsHorizontal,
                                  //   color: kOffBlackColor.withOpacity(.3),
                                  // ),
                                  Icon(PhosphorIconsRegular.dotsThree, color: kOffBlackColor.withOpacity(.5),),
                                ],
                              ),
                            ),

                            Container(
                              margin: EdgeInsets.only(bottom: 10),
                              padding: EdgeInsets.all(kDefaultPadding - 9),
                              decoration: BoxDecoration(
                                color: kWhiteColor,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Colors.black26.withOpacity(.2),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    offset: Offset(0, -5),
                                    blurRadius: 55,
                                    color: kPrimaryColor.withOpacity(.2),
                                  ),
                                ],
                              ),

                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(2),
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: Colors.purple,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: Image.asset(
                                            "assets/images/avatar5.png",
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 10),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Dean Winchester",
                                            style: TextStyle(
                                              color: kOffBlackColor,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                          Text(
                                            "Consultant",
                                            style: TextStyle(
                                              color: kOffBlackColor.withOpacity(
                                                .5,
                                              ),
                                              fontSize: 10,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  // Icon(
                                  //   MdiIcons.dotsHorizontal,
                                  //   color: kOffBlackColor.withOpacity(.3),
                                  // ),

                                  Icon(
                                    PhosphorIconsRegular.dotsThree, 
                                    color: kOffBlackColor.withOpacity(.5),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          
          
          ],
        ),
      ),
    );
  }
}
