import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:news_app_ui/screens/home/components/body.dart';
import 'package:news_app_ui/widgets/constants.dart';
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
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: kTextLightColor,
            // backgroundColor: const Color(0xF8E6EBEF),
            child: IconButton(
              onPressed: () {},
              icon: Icon(MdiIcons.menu, color: kTextColor),
            ),
          ),
        ),

        actions: [
          CircleAvatar(
            backgroundColor: kTextLightColor,
            child: IconButton(
              onPressed: () {},
              icon: Icon(
                PhosphorIconsRegular.magnifyingGlass,
                color: kTextColor,
              ),
            ),
          ),
          SizedBox(width: kDefaultPadding / 2),
          // CircleAvatar(
          //   backgroundColor: kTextLightColor,
          //   child: IconButton(
          //     onPressed: () {},
          //     icon: Icon(PhosphorIconsRegular.bell, color: kTextColor,)
          //   ),
          // ),
          Stack(
            clipBehavior:
                Clip.none, // Allows the dot to sit outside the CircleAvatar
            children: [
              CircleAvatar(
                backgroundColor: kTextLightColor,
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(PhosphorIconsRegular.bell, color: kTextColor),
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

          SizedBox(width: kDefaultPadding / 2),
        ],
      ),
      
      body: Body(),
    );
  }
}
