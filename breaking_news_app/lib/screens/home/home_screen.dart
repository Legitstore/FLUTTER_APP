import 'package:breaking_news_app/screens/home/components/body.dart';
import 'package:breaking_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
              onPressed: () {},
              icon: Icon(MdiIcons.menu, color: kBlackColor, size: 22,),
            ),
          ),
        ),

        actions: [
          CircleAvatar(
            radius: 20,
            backgroundColor: kLightGreyColor,
            child: IconButton(
              onPressed: () {},
              icon: Icon(
                PhosphorIconsRegular.magnifyingGlass,
                color: kBlackColor,
                size: 22,
              ),
            ),
          ),
          SizedBox(width: kPadding10),
          
          Stack(
            clipBehavior:
                Clip.none, // Allows the dot to sit outside the CircleAvatar
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: kLightGreyColor,
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(PhosphorIconsRegular.bell, color: kBlackColor, size: 22,),
                ),
              ),

              // 🔴 SMALL RED NOTIFICATION DOT
              Positioned(
                top: 12, // Adjust dot vertical position
                right: 10, // Adjust dot horizontal position
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors
                          .white, // Optional white border for cleaner look
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(width: kPadding15),
        ],
      ),
      
      body: Body(),
    );
  }
}
