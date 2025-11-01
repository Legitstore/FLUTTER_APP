import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:plant_app/components/my_bottom_nav_bar.dart';
// import 'package:plant_app/constants.dart';
import 'package:plant_app/screens/home/body.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: Body(),
      bottomNavigationBar: MyBottomNavBar(),
    
      //! CONVERTED THIS TO MYBOTTOMNAVBAR WITH EXTRACT WIDGET
      // bottomNavigationBar: Container(
      //   padding: EdgeInsets.only(
      //     left: kDefaultPadding * 2, 
      //     right: kDefaultPadding * 2, 
      //     bottom: kDefaultPadding, 
      //   ),
      //   height: 80,
      //   decoration: BoxDecoration(
      //     color: Colors.white,
      //     boxShadow: [
      //       BoxShadow(
      //         offset: Offset(0, -10),
      //         blurRadius: 35,
      //         color: kPrimaryColor.withOpacity(0.30),
      //       )
      //     ]
      //   ),
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //     children: [
      //       IconButton(
      //         onPressed: () {}, 
      //         icon: Icon(Icons.star),
      //         color: kPrimaryColor, 
      //       ),
      //       IconButton(
      //         onPressed: () {}, 
      //         icon: Icon(Icons.heart_broken_sharp),
      //         // color: kPrimaryColor, 
      //       ),
      //       IconButton(
      //         onPressed: () {}, 
      //         icon: Icon(Icons.person_2_outlined),
      //         // color: kPrimaryColor, 
      //       ),
            
            
            
            
      //       // IconButton(              
      //       //   onPressed: () {}, 
      //       //   icon: SvgPicture.asset(
      //       //     'assets/icons/Link.svg', 
      //       //     color: kPrimaryColor, 
      //       //   ),
      //       // ),
            
           
            
      //     ],
      //   ),
      // ),
    
    
    
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      elevation: 0,
      leading: IconButton(
          onPressed: () {},
          icon: SvgPicture.asset('assets/icons/Filter.svg')
      ),
    );
  }
}






