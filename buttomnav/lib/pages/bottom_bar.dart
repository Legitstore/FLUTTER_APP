
import 'package:flutter/material.dart';
import 'package:buttomnav/pages/home_page.dart';





void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BottomBar(),
    ));

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}


class _BottomBarState extends State<BottomBar> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    Center(child: Text("Search Page", style: TextStyle(fontSize: 24))),
    // Center(child: Text("Notifications Page", style: TextStyle(fontSize: 24))),
    // Center(child: Text("Messages Page", style: TextStyle(fontSize: 24))),
    // Center(child: Text("Profile Page", style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.grey[300],
        
        type: BottomNavigationBarType.fixed, // needed for 4+ items
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Colors.blue,   // color for selected item
        unselectedItemColor: Colors.grey, // color for unselected items
        selectedLabelStyle: TextStyle(
          fontSize: 16, 
          fontWeight: FontWeight.bold,
        ), // label style when selected
        unselectedLabelStyle: TextStyle(
          fontSize: 14,
        ), //
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home",),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          // BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notification"),
          // BottomNavigationBarItem(icon: Icon(Icons.message), label: "Message"),
          // BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

// =========== GOOD =========== 
// class _BottomBarState extends State<BottomBar> {
//   int _currentIndex = 0;

//   final List<Widget> _pages = [
    
//     HomePage(),
//     Center(child: Text("Search Page", style: TextStyle(fontSize: 24))),
//     Center(child: Text("Profile Page", style: TextStyle(fontSize: 24))),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
      
//       body: _pages[_currentIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (index) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//         items: [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//           BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//         ],
//       ),
//     );
//   }
// }


// =========== GOOD END =========== 


// void main() => runApp(MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: BottomBar(),
//     ));

// class BottomBar extends StatefulWidget {
//   @override
//   State<BottomBar> createState() => _BottomBarState();
// }

// class _BottomBarState extends State<BottomBar> {
//   int _currentIndex = 0;

//   final List<Widget> _pages = [
//     HomePage(),
//     Center(child: Text("Search Page", style: TextStyle(fontSize: 24))),
    // Center(child: Text("Messages Page", style: TextStyle(fontSize: 24))),
    // Center(child: Text("Notifications Page", style: TextStyle(fontSize: 24))),
//     Center(child: Text("Community Page", style: TextStyle(fontSize: 24))),
//     Center(child: Text("Profile Page", style: TextStyle(fontSize: 24))),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _pages[_currentIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed, // needed for more than 3 items
//         currentIndex: _currentIndex,
//         onTap: (index) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//           BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          // BottomNavigationBarItem(icon: Icon(Icons.message), label: "Message"),
          // BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notification"),
//           BottomNavigationBarItem(icon: Icon(Icons.group), label: "Community"),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//         ],
//       ),
//     );
//   }
// }














