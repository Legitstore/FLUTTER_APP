import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:plant_apps1/constants.dart';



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
        bottom: kDefaultPadding
      ),
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 15),
            blurRadius: 35,
            color: kPrimaryColor.withOpacity(0.38)
          )
        ]
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {}, 
            icon: Icon(MdiIcons.star, color: kPrimaryColor,)
          ),
          IconButton(
            onPressed: () {}, 
            icon: Icon(MdiIcons.heartOutline,)
          ),
          IconButton(
            onPressed: () {}, 
            icon: Icon(MdiIcons.accountOutline,)
          ),
        ],
      ),
    );
  }
}


