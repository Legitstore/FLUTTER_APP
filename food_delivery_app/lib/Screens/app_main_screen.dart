import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery_app/Screens/food_app_home_screen.dart';
import 'package:food_delivery_app/Screens/profile_screen.dart';
import 'package:food_delivery_app/Widgets/constants.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class AppMainScreen extends StatefulWidget {
  const AppMainScreen({super.key});

  @override
  State<AppMainScreen> createState() => _AppMainScreenState();
}

class _AppMainScreenState extends State<AppMainScreen> {
  int currentIndex = 0;

  final List<Widget> _pages = [
    FoodAppHomeScreen(),
    Scaffold(),
    // Center(child: Text("HEART"),),
    ProfileScreen(),
    Scaffold(),
    // Center(child: Text("SEARCH"),),
    // Center(child: Text("CART"),),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: _pages,
      ),
      // body: _pages[currentIndex],

      bottomNavigationBar: Container(
        height: 90,
        decoration: BoxDecoration(color: Colors.white),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItems(Icons.home, "A", 0),
            SizedBox(width: 10),
            _buildNavItems(PhosphorIconsBold.heart, "B", 1),
            SizedBox(width: 90),
            _buildNavItems(Icons.person_2_outlined, "C", 2),
            SizedBox(width: 10),

            Stack(
              clipBehavior: Clip.none,
              children: [
                _buildNavItems(PhosphorIconsBold.shoppingCart, "D", 3),

                Positioned(
                  right: -7,
                  top: 16,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: red,
                    child: Text(
                      "0",
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                  ),
                ),

                Positioned(
                  top: -25,
                  right: 155,
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor: red,
                    child: Icon(CupertinoIcons.search, size: 35, color: Colors.white,),
                  ),
                ),
              
              
              
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItems(IconData icon, String label, int index) {
    return InkWell(
      onTap: () {
        setState(() {
          currentIndex = index;
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 20,
            color: currentIndex == index ? red : Colors.grey,
          ),
          SizedBox(height: 5),
          CircleAvatar(
            radius: 3,
            backgroundColor: currentIndex == index ? red : Colors.transparent,
          ),
        ],
      ),
    );
  }
}
