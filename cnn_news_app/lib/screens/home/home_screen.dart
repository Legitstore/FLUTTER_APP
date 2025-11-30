
import 'package:cnn_news_app/screens/home/components/body.dart';
import 'package:cnn_news_app/widgets/constants.dart';
import 'package:cnn_news_app/widgets/weather_dropdown_button.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, 
  });
  // final NewsModel news;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: buildAppBar(),
      body: Body(),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      backgroundColor: kWhiteColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: Center(
        child: CircleAvatar(
          backgroundColor: kOffWhiteColor,
          child: IconButton(
            onPressed: () {}, 
            icon: Icon(MdiIcons.menu, color: kBlackColor, size: 20,),
          ),
        ),
      ),

      actions: [
        WeatherDropdownButton(),
        Stack(
          
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: kOffWhiteColor,
              child: IconButton(
                onPressed: () {}, 
                icon: Icon(PhosphorIconsRegular.bell, size: 20, color: kBlackColor,)
              ),
            ),

            Positioned(
              top: 13,
              right: 11,
              child: Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(50)
                ),
              ),
            ),
          ],
        ),
        SizedBox(width: kPadding10,)
      ],
    );
  }
}