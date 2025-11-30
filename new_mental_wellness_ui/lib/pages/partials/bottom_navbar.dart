import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:new_mental_wellness_ui/pages/category_page.dart';
import 'package:new_mental_wellness_ui/pages/chat_messages.dart';
import 'package:new_mental_wellness_ui/pages/home_page.dart';
import 'package:new_mental_wellness_ui/widgets/constants.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CustomBottomNavbar extends StatefulWidget {
  const CustomBottomNavbar({super.key});

  @override
  State<CustomBottomNavbar> createState() => _CustomBottomNavbarState();
}

class _CustomBottomNavbarState extends State<CustomBottomNavbar> {
  int currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    CategoryPage(),
    ChatMessages(),
    const Center(child: Text('Profile Page')),
  ];

  void onItemTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[currentIndex],
      bottomNavigationBar: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(
          horizontal: kDefaultPadding,
          vertical: 0,
        ),
        decoration: BoxDecoration(
          color: kWhiteColor,
          boxShadow: [
            BoxShadow(
              blurRadius: 25,
              offset: const Offset(0, -8),
              color: kPrimaryColor.withOpacity(.15),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(PhosphorIconsFill.house, 0),
            _buildNavItem(PhosphorIconsFill.gridFour, 1),
            _buildNavItem(MdiIcons.email, 2),
            _buildNavItem(MdiIcons.account, 3),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    final bool isActive = currentIndex == index;

    return GestureDetector(
      onTap: () => onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 25,
            color: isActive ? kPrimaryColor : kPrimaryColor.withOpacity(.2),
          ),
          if (isActive)
            AnimatedContainer(
              duration: Duration(milliseconds: 200),
              child: CustomPaint(
                painter: CurvedIndicatorPainter(),
                size: const Size(35, 9), // triangle size
                
              ),
            ),
        ],
      ),
    );
  }
}




class CurvedIndicatorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = kPrimaryColor
      ..style = PaintingStyle.fill;

    final Path path = Path()
      ..moveTo(0, size.height)
      ..quadraticBezierTo(
        size.width * 0.25, size.height * 0.8, // left slope
        size.width * 0.5, 0,                  // peak
      )
      ..quadraticBezierTo(
        size.width * 0.75, size.height * 0.8, // right slope
        size.width, size.height,              // end
      )
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

