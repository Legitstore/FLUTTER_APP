import 'package:breaking_news_app/screens/discovery/discovery_screen.dart';
import 'package:breaking_news_app/screens/home/home_screen.dart';
import 'package:breaking_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';




class CustomBottomNavbar extends StatefulWidget {
  const CustomBottomNavbar({super.key});

  @override
  State<CustomBottomNavbar> createState() => _CustomBottomNavbarState();
}

class _CustomBottomNavbarState extends State<CustomBottomNavbar> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    DiscoveryScreen(),
    // DiscoveryPageScreen(),
    // Center(child: Text('home', style: TextStyle(color: kBlackColor),),),
    Center(child: Text('discovery', style: TextStyle(color: kBlackColor),),),
    Center(child: Text('bookmark', style: TextStyle(color: kBlackColor),),),
    Center(child: Text('profile', style: TextStyle(color: kBlackColor),),),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],


      bottomNavigationBar: Container(
        height: 70,
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 5,
        ),
        decoration: BoxDecoration(
          color: kWhiteColor,
          border: Border(
            top: BorderSide(color: kBlackColor.withOpacity(.3)),
          ),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, -10),
              blurRadius: 35,
              color: kBlackColor.withOpacity(.2)
            )
          ]
        ),
        child: GNav(
          selectedIndex: _selectedIndex,
          onTabChange: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          gap: 5,
          padding: EdgeInsets.symmetric(horizontal: 7, vertical: 10), 
          activeColor: kWhiteColor,
          tabBackgroundColor: kBlueColor, 
          iconSize: 24,
          color: kBlackColor.withOpacity(.3),
          duration: Duration(milliseconds: 500),
          curve: Curves.easeOutExpo,
          tabBorderRadius: 20, 
          tabs: [
            // GButton(icon: LineIcons.home, text: 'Home'),
            GButton(
              icon: _selectedIndex == 0
                  ? MdiIcons.home
                  : MdiIcons.homeOutline,
              text: 'Home',
            ),
            
            GButton(
              icon: _selectedIndex == 1
                  ? MdiIcons.web
                  : PhosphorIconsRegular.globe,
              text: 'World',
            ),
            GButton(
              icon: _selectedIndex == 2
                  ? MdiIcons.bookmark
                  : MdiIcons.bookmarkOutline,
              text: 'Bookmark',
            ),
           
            GButton(
              icon: _selectedIndex == 3
                  ? MdiIcons.account
                  : MdiIcons.accountOutline,
              text: 'Profile',
            ),
            // GButton(icon: PhosphorIconsRegular.globe, text: 'World'),
            // GButton(icon: LineIcons.bookmark, text: 'Bookmark'),
            // GButton(icon: PhosphorIconsRegular.user, text: 'Profile'),
          ],
        ),
      ),
    );
  }
}






