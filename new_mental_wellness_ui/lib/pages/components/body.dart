import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:new_mental_wellness_ui/widgets/constants.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,

      body: Column(
        children: [
          Padding(
            // padding: const EdgeInsets.only(
            //   left: kDefaultPadding + 5,
            //   right: kDefaultPadding + 5,
            //   top: kDefaultPadding,
            //   bottom: 0,
            // ),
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
                      child: Icon(MdiIcons.bell, color: kWhiteColor, size: 18),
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

                SizedBox(height: 15),

                //? CUSTOM REUSEABLE HEADER TITLE
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "How do you feel?",
                      style: TextStyle(
                        color: kWhiteColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),

                    IconButton(
                      onPressed: () {},
                      icon: Icon(MdiIcons.dotsHorizontal, color: kWhiteColor),
                    ),
                  ],
                ),

                SizedBox(height: 8),

                //? CUSTOM EMOTION TILE
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: kPrimaryLightColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text("😟", style: TextStyle(fontSize: 25)),
                        ),
                        SizedBox(height: 3),
                        Text('Badly', style: TextStyle(color: kWhiteColor)),
                      ],
                    ),

                    Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: kPrimaryLightColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text("😟", style: TextStyle(fontSize: 25)),
                        ),
                        SizedBox(height: 3),
                        Text('Badly', style: TextStyle(color: kWhiteColor)),
                      ],
                    ),

                    Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: kPrimaryLightColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text("😟", style: TextStyle(fontSize: 25)),
                        ),
                        SizedBox(height: 3),
                        Text('Badly', style: TextStyle(color: kWhiteColor)),
                      ],
                    ),

                    Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: kPrimaryLightColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text("😟", style: TextStyle(fontSize: 25)),
                        ),
                        SizedBox(height: 3),
                        Text('Badly', style: TextStyle(color: kWhiteColor)),
                      ],
                    ),
                  ],
                ),
              
              ],
            ),
          ),

          SizedBox(height: 10),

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

                  //? CUSTOM REUSEABLE HEADER TITLE
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Exercises",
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
                          Container(
                            margin: EdgeInsets.only(bottom: 10),
                            padding: EdgeInsets.all(kDefaultPadding - 9),
                            decoration: BoxDecoration(
                              color: kWhiteColor,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.black26.withOpacity(.2)),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.orange,
                                        borderRadius: BorderRadius.circular(8)
                                      ),
                                      child: Icon(MdiIcons.heart, color: kWhiteColor,),
                                    ),
                                    SizedBox(width: 10,),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Speaking skills",
                                          style: TextStyle(
                                            color: kOffBlackColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                        Text(
                                          "16 Exercises",
                                          style: TextStyle(
                                            color: kOffBlackColor.withOpacity(.5),
                                            fontSize: 10,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                Icon(PhosphorIconsRegular.dotsThree, color: kOffBlackColor.withOpacity(.5),),
                          
                                // Icon(MdiIcons.dotsHorizontal, color: kOffBlackColor,)
                              ],
                            ),                        
                          ),
                        
                          Container(
                            margin: EdgeInsets.only(bottom: 10),
                            padding: EdgeInsets.all(kDefaultPadding - 9),
                            decoration: BoxDecoration(
                              color: kWhiteColor,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.black26.withOpacity(.2)),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.blue.shade800,
                                        borderRadius: BorderRadius.circular(8)
                                      ),
                                      child: Icon(MdiIcons.account, color: kWhiteColor,),
                                    ),
                                    SizedBox(width: 10,),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Reading speed",
                                          style: TextStyle(
                                            color: kOffBlackColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                        Text(
                                          "8 Exercises",
                                          style: TextStyle(
                                            color: kOffBlackColor.withOpacity(.5),
                                            fontSize: 10,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                Icon(PhosphorIconsRegular.dotsThree, color: kOffBlackColor.withOpacity(.5),),
                          
                                // Icon(MdiIcons.dotsHorizontal, color: kOffBlackColor,)
                              ],
                            ),                        
                          ),
                        
                          Container(
                            margin: EdgeInsets.only(bottom: 10),
                            padding: EdgeInsets.all(kDefaultPadding - 9),
                            decoration: BoxDecoration(
                              color: kWhiteColor,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.black26.withOpacity(.2)),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.pink,
                                        borderRadius: BorderRadius.circular(8)
                                      ),
                                      child: Icon(MdiIcons.star, color: kWhiteColor,),
                                    ),
                                    SizedBox(width: 10,),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Writing skills",
                                          style: TextStyle(
                                            color: kOffBlackColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                        Text(
                                          "6 Exercises",
                                          style: TextStyle(
                                            color: kOffBlackColor.withOpacity(.5),
                                            fontSize: 10,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                          
                                Icon(PhosphorIconsRegular.dotsThree, color: kOffBlackColor.withOpacity(.5),),
                                // Icon(MdiIcons.dotsHorizontal, color: kOffBlackColor.withOpacity(.2),),
                              ],
                            ),                        
                          ),
                        
                          Container(
                            margin: EdgeInsets.only(bottom: 10),
                            padding: EdgeInsets.all(kDefaultPadding - 9),
                            decoration: BoxDecoration(
                              color: kWhiteColor,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.black26.withOpacity(.2)),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.green,
                                        borderRadius: BorderRadius.circular(8)
                                      ),
                                      child: Icon(MdiIcons.dotsHorizontalCircle, color: kWhiteColor,),
                                    ),
                                    SizedBox(width: 10,),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Listening skills",
                                          style: TextStyle(
                                            color: kOffBlackColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                        Text(
                                          "10 Exercises",
                                          style: TextStyle(
                                            color: kOffBlackColor.withOpacity(.5),
                                            fontSize: 10,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                Icon(PhosphorIconsRegular.dotsThree, color: kOffBlackColor.withOpacity(.5),),
                          
                                // Icon(MdiIcons.dotsHorizontal, color: kOffBlackColor,)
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
    );
  }
}
