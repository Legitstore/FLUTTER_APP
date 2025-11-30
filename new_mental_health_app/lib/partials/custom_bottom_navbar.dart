import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:new_mental_health_app/widgets/constants.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CustomBottomNavbar extends StatefulWidget {
  const CustomBottomNavbar({super.key});

  @override
  State<CustomBottomNavbar> createState() => _CustomBottomNavbarState();
}

class _CustomBottomNavbarState extends State<CustomBottomNavbar> {
  int currentIndex = 0;
  final List<Widget> _pages = [
    Center(child: Text("home"),),
    Center(child: Text("add"),),
    Center(child: Text("email"),),
    Center(child: Text("profile"),),
  ];

  void onItemTapping(int index){
    setState(() {
      currentIndex = index;
    });
  }



  Widget _buildNavItem(IconData icon, int index){
    final bool isActive = currentIndex == index;
    return GestureDetector(
      onTap: () => onItemTapping(index),
      child: Column(
        children: [
          Icon(
            icon,
            size: 25,
            color: isActive ? kPrimaryColor : kPrimaryColor.withOpacity(.2),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[currentIndex],
      bottomNavigationBar: SizedBox(
        height: 50,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(PhosphorIconsLight.house, 0),
            _buildNavItem(PhosphorIconsLight.gridFour, 1),
            _buildNavItem(MdiIcons.email, 2),
            _buildNavItem(MdiIcons.account, 3),
          ],
        ),
      ),
    );
  }
}





