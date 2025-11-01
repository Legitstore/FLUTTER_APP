import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:plant_apps1/constants.dart';
import 'package:plant_apps1/screen/home/components/body.dart';
import 'package:plant_apps1/screen/home/components/my_bottom_nav_bar.dart';
// import 'package:phosphor_flutter/phosphor_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: Body(),
      bottomNavigationBar: MyBottomNavBar(),


      //? CONVERT THIS WITH EXTRACT METHOD
      //*convert into MYBOTTOMNAVBAR
      //? the seventh step inside the homepage  
      // bottomNavigationBar: Container(
      //   padding: EdgeInsets.only(
      //     left: kDefaultPadding * 2,
      //     right: kDefaultPadding * 2,
      //     bottom: kDefaultPadding
      //   ),
      //   height: 80,
      //   decoration: BoxDecoration(
      //     color: Colors.white,
      //     boxShadow: [
      //       BoxShadow(
      //         offset: Offset(0, 15),
      //         blurRadius: 35,
      //         color: kPrimaryColor.withOpacity(0.38)
      //       )
      //     ]
      //   ),
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //     children: [
      //       IconButton(
      //         onPressed: () {}, 
      //         icon: Icon(MdiIcons.star, color: kPrimaryColor,)
      //       ),
      //       IconButton(
      //         onPressed: () {}, 
      //         icon: Icon(MdiIcons.heartOutline,)
      //       ),
      //       IconButton(
      //         onPressed: () {}, 
      //         icon: Icon(MdiIcons.accountOutline,)
      //       ),
      //     ],
      //   ),
      // ),




      //? CONVERT THIS WITH EXTRACT METHOD
      // appBar: AppBar(
      //   leading: Padding(
      //     padding: const EdgeInsets.all(8.0),
      //     child: CircleAvatar(
      //       backgroundColor: Colors.black12,
      //       child: IconButton(
      //         onPressed: () {},
      //         icon: Icon(MdiIcons.sortVariant, color: kBackgroundColor,),
      //         // icon: SvgPicture.asset('assets/icons/menu.svg'),
      //         // icon: Icon(PhosphorIcons.sortAscending()),
      //         // icon: Icon(MdiIcons.arrowLeft, color: Colors.black),
            
      //         // icon: Icon(PhosphorIcons.arrowLeft(PhosphorIconsStyle.bold)),
      //       ),
      //     ),
      //   ),
      //   // title: Text('Welcome'),
      // ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: Colors.black12,
          child: IconButton(
            onPressed: () {},
            icon: Icon(MdiIcons.sortVariant, color: kBackgroundColor,),
          ),
        ),
      ),
    );
  }
}


















