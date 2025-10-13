import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  // Widget build(BuildContext context) {
  //   return BottomAppBar(
  //     color: Colors.grey[300],
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceAround,
  //       children: [
  //         IconButton(
  //           icon: Icon(
  //             Icons.home,
  //             color: currentIndex == 0 ? Colors.blue : Colors.grey,
  //           ),
  //           onPressed: () => onTap(0),
  //         ),
  //         IconButton(
  //           icon: Icon(
  //             Icons.people,
  //             color: currentIndex == 1 ? Colors.blue : Colors.grey,
  //           ),
  //           onPressed: () => onTap(1),
  //         ),
  //         IconButton(
  //           icon: Icon(
  //             Icons.notifications,
  //             color: currentIndex == 2 ? Colors.blue : Colors.grey,
  //           ),
  //           onPressed: () => onTap(2),
  //         ),
  //         IconButton(
  //           icon: Icon(
  //             Icons.message,
  //             color: currentIndex == 3 ? Colors.blue : Colors.grey,
  //           ),
  //           onPressed: () => onTap(3),
  //         ),
  //         IconButton(
  //           icon: Icon(
  //             Icons.person,
  //             color: currentIndex == 4 ? Colors.blue : Colors.grey,
  //           ),
  //           onPressed: () => onTap(4),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  // Widget build(BuildContext context) {
  //   return NavigationBar(
  //     selectedIndex: currentIndex,
  //     onDestinationSelected: onTap,
  //     backgroundColor: Colors.grey[300],
  //     indicatorColor: Colors.blue.withOpacity(0.1),
  //     destinations: const [
  //       NavigationDestination(icon: Icon(Icons.home), label: ""),
  //       NavigationDestination(icon: Icon(Icons.people), label: ""),
  //       NavigationDestination(icon: Icon(Icons.notifications), label: ""),
  //       NavigationDestination(icon: Icon(Icons.message), label: ""),
  //       NavigationDestination(icon: Icon(Icons.person), label: ""),
  //     ],
  //   );
  // }

 
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Colors.grey[300], // Twitter-like clean background
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,

      // 👇 remove labels
      showSelectedLabels: false,
      showUnselectedLabels: false,

      // 👇 compact nav bar
      iconSize: 28, // bigger icons for bold effect
      selectedItemColor: Colors.black, // bold dark for active
      unselectedItemColor: Colors.grey, // light grey for inactive

      selectedLabelStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ), 

      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.notifications_none),label: "",),
        BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
      ],
    );
  }




}
