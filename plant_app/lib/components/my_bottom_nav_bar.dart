import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
import 'package:plant_app/constants.dart';


class MyBottomNavBar extends StatelessWidget {
  const MyBottomNavBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: kDefaultPadding * 2, 
        right: kDefaultPadding * 2, 
        bottom: kDefaultPadding, 
      ),
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, -10),
            blurRadius: 35,
            color: kPrimaryColor.withOpacity(0.30),
          )
        ]
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            iconSize: 40,
            onPressed: () {}, 
            icon: Icon(Icons.star),
            color: kPrimaryColor, 
          ),
          IconButton(
            iconSize: 40,
            onPressed: () {}, 
            icon: Icon(Icons.heart_broken_sharp),
            // color: kPrimaryColor, 
          ),
          IconButton(
            iconSize: 40,
            onPressed: () {}, 
            icon: Icon(Icons.person_2_outlined),
            // color: kPrimaryColor, 
          ),

          // IconButton(              
          //   onPressed: () {}, 
          //   icon: SvgPicture.asset(
          //     'assets/icons/Star_filled.svg', 
          //     color: kPrimaryColor, 
              
          //   ),
          // ),
          
          
         
          
        ],
      ),
    );
  }
}

