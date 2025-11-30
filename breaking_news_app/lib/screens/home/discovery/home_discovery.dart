import 'package:breaking_news_app/screens/home/discovery/body.dart';
import 'package:breaking_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';


class HomeDiscovery extends StatelessWidget {
  const HomeDiscovery({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: AppBar(
        backgroundColor: kWhiteColor,
        surfaceTintColor: Colors.transparent, // 👈 stop color shifting
        elevation: 0,
        scrolledUnderElevation: 0, // 👈 no change on scroll
        leading: Center(
          child: CircleAvatar(
            radius: 20,
            backgroundColor: kLightGreyColor,
            // backgroundColor: const Color(0xF8E6EBEF),
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(MdiIcons.chevronLeft, color: kBlackColor, size: 22,),
            ),
          ),
        ),

        
      ),
      
      body: Body(),
    );
  }
}