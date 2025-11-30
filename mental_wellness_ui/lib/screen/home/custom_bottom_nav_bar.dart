import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:mental_wellness_ui/constants.dart';
import 'package:mental_wellness_ui/screen/categories/category_screen.dart';
import 'package:mental_wellness_ui/screen/home/home_screen.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';




class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({
    super.key,
  });

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeScreen(),
    CategoryScreen(),
    const Center(child: Text('Email Page')),
    const Center(child: Text('Profile Page')),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
        height: 60,
        decoration: BoxDecoration(
          color: kWhiteColor,
          boxShadow: [
            BoxShadow(
              offset: Offset(0, -10),
              blurRadius: 35,
              color: kPrimaryColor.withOpacity(0.20),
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
    final bool isActive = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isActive ? kPrimaryColor : Colors.grey,
            size: 20,
          ),
          SizedBox(height: 5),

          /// Triangle Indicator
          AnimatedContainer(
            duration: Duration(milliseconds: 250),
            height: isActive ? 8 : 0,
            width: 28,
            child: isActive
                ? CustomPaint(
                    painter: TrianglePainter(color: kPrimaryColor),
                  )
                : null,
          ),
        ],
      ),
    );
  }


}

class TrianglePainter extends CustomPainter {
  final Color color;
  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final Path path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}












// class _CustomBottomNavBarState extends State<CustomBottomNavBar>{
//   int _selectedIndex = 0;

//   final List<Widget> _pages = [
//     HomeScreen(),
//     const Center(child: Text('Category Page')),
//     const Center(child: Text('Email Page')),
//     const Center(child: Text('Profile Page')),
//   ];

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _pages[_selectedIndex],

//       bottomNavigationBar: Container(
//         padding: EdgeInsets.symmetric(horizontal: kDefaultPadding,),
//         height: 80,
//         decoration: BoxDecoration(
//           color: kWhiteColor,
//           boxShadow: [
//             BoxShadow(
//               offset: Offset(0, -10),
//               blurRadius: 35,
//               color: kPrimaryColor.withOpacity(0.20),
//             ),
//           ],
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             _buildNavItem(PhosphorIconsFill.house, "", 0),
//             _buildNavItem(PhosphorIconsFill.gridFour, "", 1),
//             _buildNavItem(MdiIcons.email, "", 2),
//             _buildNavItem(MdiIcons.account, "", 3),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNavItem(IconData icon, String label, int index) {
//     final bool isActive = _selectedIndex == index;

//     return GestureDetector(
//       onTap: () => _onItemTapped(index),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             icon,
//             color: isActive ? kPrimaryColor : Colors.grey,
//             size: 26,
//           ),
//           SizedBox(height: 4),
//           Text(
//             label,
//             style: TextStyle(
//               color: isActive ? kPrimaryColor : Colors.grey,
//               fontSize: 12,
//               fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//           SizedBox(height: 4),
//           AnimatedContainer(
//             duration: Duration(milliseconds: 250),
//             height: isActive ? 7 : 0,
//             width: 18,
//             child: isActive
//                 ? CustomPaint(
//                     painter: TrianglePainter(color: kPrimaryColor),
//                   )
//                 : null,
//           ),
//         ],
//       ),
//     );
//   }
// }

// class TrianglePainter extends CustomPainter {
//   final Color color;
//   TrianglePainter({required this.color});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final Paint paint = Paint()..color = color..style = PaintingStyle.fill;

//     final Path path = Path()
//       ..moveTo(size.width / 2, 0)
//       ..lineTo(size.width, size.height)
//       ..lineTo(0, size.height)
//       ..close();

//     canvas.drawPath(path, paint);
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }

















// class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: kDefaultPadding / 2, vertical: kDefaultPadding),
//       height: 80,
//       decoration: BoxDecoration(
//         color: kWhiteColor,
//         boxShadow: [
//           BoxShadow(
//             offset: Offset(0, -10),
//             blurRadius: 35,
//             color: kPrimaryColor.withOpacity(0.38),
//           ),
//         ]
//       ),
    
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
          
//           IconButton(
//             onPressed:  (){}, 
//             icon: Icon(PhosphorIconsFill.house)
//           ),
//           IconButton(
//             onPressed:  (){}, 
//             icon: Icon(PhosphorIconsFill.gridFour)
//           ),
//           IconButton(
//             onPressed:  (){}, 
//             icon: Icon(MdiIcons.email)
//           ),
//           IconButton(
//             onPressed:  (){}, 
//             icon: Icon(MdiIcons.account)
//           ),
//         ],
//       ),
//     );
//   }
// }















