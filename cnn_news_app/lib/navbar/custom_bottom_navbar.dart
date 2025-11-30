

import 'package:cnn_news_app/models/news_models.dart';
import 'package:cnn_news_app/screens/bookmark/bookmark_screen.dart';
import 'package:cnn_news_app/screens/explore/explore_screen.dart';
import 'package:cnn_news_app/screens/home/home_screen.dart';
import 'package:cnn_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import 'package:phosphor_flutter/phosphor_flutter.dart';



class CustomBottomNavbar extends StatefulWidget {
  const CustomBottomNavbar({super.key, required this.news});
  final NewsModel news;

  @override
  State<CustomBottomNavbar> createState() => _CustomBottomNavbarState();
}

class _CustomBottomNavbarState extends State<CustomBottomNavbar> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    BookmarkScreen(),
    ExploreScreen(),
    Center(child: Text('profile', style: TextStyle(color: kBlackColor),),),
  ];





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      extendBody: true,
      // body: _pages[_selectedIndex],
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),


      bottomNavigationBar: Container(
        
        height: 50,
        margin: EdgeInsets.symmetric(
          horizontal: kDefaultPadding * 4,
          vertical: kDefaultPadding
        ),
        padding: EdgeInsets.symmetric(horizontal: kPadding15,),
        decoration: BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(
              blurRadius: 16,
              offset: Offset(0, -3),
              color: kBlackColor.withOpacity(.2)
            ),
          ],
        ),
        child: GNav(
          backgroundColor: Colors.transparent,
          selectedIndex: _selectedIndex,
          onTabChange: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },


          padding: EdgeInsets.symmetric(vertical: 3, horizontal: 3),
          gap: 2,
          duration: Duration(milliseconds: 100),
          curve: Curves.easeOut,
          hoverColor: kBlueColor,
          activeColor: kBlueColor,
          iconSize: 19,
          tabs: [
            GButton(
              icon: _selectedIndex == 0 
                  ? MdiIcons.emailOpen
                  : PhosphorIconsRegular.envelopeOpen,
            ),
            GButton(
              icon: _selectedIndex == 1
                  ? MdiIcons.bookmark
                  : PhosphorIconsRegular.bookmarkSimple,
            ),
        
            GButton(
              icon: _selectedIndex == 2
                  ? MdiIcons.compass
                  : PhosphorIconsRegular.compass,
            ),

            GButton(
              icon: _selectedIndex == 3
                  ? PhosphorIconsBold.user
                  : PhosphorIconsRegular.user,
            ),
        
          ],
        ),
      ),
    
    
    );
  }
}