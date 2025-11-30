import 'package:flutter/material.dart';
import 'package:mentel_health/screen/category_page.dart';
import 'package:mentel_health/screen/chat_page.dart';
import 'package:mentel_health/screen/home_page.dart';


/// This widget handles the bottom navigation and page switching
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  // Screens for each tab
  final List<Widget> _screens = [
    HomePage(),
    CategoryPage(),
    ChatPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Display the selected page
      body: _screens[_currentIndex],

      // Bottom navigation bar with icons
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF1E88E5),
        unselectedItemColor: Colors.grey[400],
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_rounded), label: ''),
        ],
      ),
    );
  }
}


























// /// This widget manages the bottom navigation and displays each screen
// class MainPage extends StatefulWidget {
//   @override
//   _MainPageState createState() => _MainPageState();
// }

// class _MainPageState extends State<MainPage> {
//   int _currentIndex = 0;

//   // Temporary placeholders — we’ll replace with real pages later
//   final List<Widget> _screens = [
//     Center(child: Text('Home Page')),
//     Center(child: Text('Category Page')),
//     Center(child: Text('Chat Page')),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // Display selected page
//       body: _screens[_currentIndex],

//       // Bottom navigation bar setup
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (index) => setState(() => _currentIndex = index),
//         backgroundColor: Colors.white,
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: Color(0xFF1E88E5),
//         unselectedItemColor: Colors.grey[400],
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: ''),
//           BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: ''),
//           BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_rounded), label: ''),
//         ],
//       ),
//     );
//   }
// }
