import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop_app/constants.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:shop_app/screens/home/components/body.dart';




class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: Body(),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        onPressed: () {}, 
        icon: SvgPicture.asset('assets/icons/back.svg'),
      ),
      actions: [
        IconButton(
          onPressed: () {}, 
          icon: SvgPicture.asset('assets/icons/Search.svg', color: kTextColor,),
        ),
        IconButton(
          onPressed: () {}, 
          // icon: SvgPicture.asset('assets/icons/Search.svg', color: kTextColor,),
          icon: Icon(MdiIcons.cart),
        ),
        SizedBox(width: kDefaultPadding / 2,),
      ],
    );
  }
}








