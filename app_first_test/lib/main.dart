import 'package:flutter/material.dart';

// void main() => runApp(
//   MaterialApp(
//     home: Scaffold(
//       appBar: AppBar(
//         title: Text('My first app'),
//         centerTitle: true,
//         backgroundColor: Colors.red[600],
//         foregroundColor: Colors.white,
//       ),
//       body: Center(
//         child: Text(
//           'Hello EasyTech',
//           style: TextStyle(
//             fontSize: 20.0,
//             fontWeight: FontWeight.bold,
//             color: Colors.grey[600],
//             fontFamily: 'IndieFlower',
//           ),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {},
//         backgroundColor: Colors.red[600],
//         foregroundColor: Colors.white,
//         child: Text('Click'),
//       ),
//     ),
//   ),
// );

void main() => runApp(MaterialApp(home: Home()));

// class Home extends StatelessWidget {
//   const Home({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('My first app'),
//         centerTitle: true,
//         backgroundColor: Colors.red[600],
//         foregroundColor: Colors.white,
//       ),
//       body: Center(
//         child: Text(
//           'Hello EasyTech',
//           style: TextStyle(
//             fontSize: 20.0,
//             fontWeight: FontWeight.bold,
//             color: Colors.grey[600],
//             fontFamily: 'IndieFlower',
//           ),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {},
//         backgroundColor: Colors.red[600],
//         foregroundColor: Colors.white,
//         child: Text('Click'),
//       ),
//     );
//   }
// }

// ===== ADDING IMAGE TO PROJECT =====
// class Home extends StatelessWidget {
//   const Home({super.key});

// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     appBar: AppBar(
//       title: Text('My first app'),
//       centerTitle: true,
//       backgroundColor: Colors.red[600],
//       foregroundColor: Colors.white,
//     ),
//     body: Center(
// child: Image(
// ===== NETWORK IMAGE =====
// image: NetworkImage('https://images.unsplash.com/photo-1758220824544-08877c5a774b?q=80&w=582&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'),

// child: Image.network('https://images.unsplash.com/photo-1758220824544-08877c5a774b?q=80&w=582&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'),

// image: AssetImage('assets/splash-2.jpg'),

// ),
//   child: Image.asset('assets/splash-2.jpg'),
// ),

//       floatingActionButton: FloatingActionButton(
//         onPressed: () {},
//         backgroundColor: Colors.red[600],
//         foregroundColor: Colors.white,
//         child: Text('Click'),
//       ),
//     );
//   }
// }

// ===== ADDING ICONS TO PROJECT =====
// class Home extends StatelessWidget {
//   const Home({super.key});

// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     appBar: AppBar(
//       title: Text('My first app'),
//       centerTitle: true,
//       backgroundColor: Colors.red[600],
//       foregroundColor: Colors.white,
//     ),
//     body: Center(
// child: Icon(
//   Icons.airport_shuttle,
//   color: Colors.lightBlue,
//   size: 50.0,
// ),

// ===== RAISED BUTTON =====
// child: ElevatedButton(
//   onPressed: () {},
//   style: ElevatedButton.styleFrom(
//     backgroundColor: Colors.lightBlue,
//     foregroundColor: Colors.white,
//     padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//     // textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//   ),
//   child: Text('Click me raised btn'),
// ),

// ===== FLAT BUTTON =====
// child: TextButton(
//   onPressed: () {
//     print('You clicked me');
//   },
//   style: TextButton.styleFrom(
//     backgroundColor: Colors.lightBlue,
//     foregroundColor: Colors.white,
//     padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//     // textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//   ),
//   child: Text('Click me flat btn'),
// ),

// ===== ICON RAISED BUTTON =====
// child: ElevatedButton.icon(
//   onPressed: () {},
//   icon: Icon(
//     Icons.mail,
//   ),
//   label: Text('Mail Me'),
//   style: ElevatedButton.styleFrom(
//     backgroundColor: Colors.amber,
//     foregroundColor: Colors.white
//   ),
// ),

// ===== ICON  BUTTON =====
//   child: IconButton(
//     onPressed: () {
//       print('You clicked me');
//     },
//     icon: Icon(Icons.alternate_email),
//     color: Colors.amber,
//     iconSize: 50,
//   ),
// ),

//       floatingActionButton: FloatingActionButton(
//         onPressed: () {},
//         backgroundColor: Colors.red[600],
//         foregroundColor: Colors.white,
//         child: Text('Click'),
//       ),
//     );
//   }
// }

// ===== ADDING CONTAINER MARGIN & PADDING TO PROJECT =====
// class Home extends StatelessWidget {
//   const Home({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('My first app'),
//         centerTitle: true,
//         backgroundColor: Colors.red[600],
//         foregroundColor: Colors.white,
//       ),
//       // body: Container(
//       //   padding: EdgeInsets.all(20),
//       //   margin: EdgeInsets.all(30),
//       //   color: Colors.grey[400],
//       //   child: Text('Hello'),
//       // ),
//       body: Padding(
//         padding: EdgeInsets.all(30),
//         child: Text('Hello'),
//       ),

//       floatingActionButton: FloatingActionButton(
//         onPressed: () {},
//         backgroundColor: Colors.red[600],
//         foregroundColor: Colors.white,
//         child: Text('Click'),
//       ),
//     );
//   }
// }

// ===== ADDING ROWS & COLUMNS TO PROJECT =====
// class Home extends StatelessWidget {
//   const Home({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('My first app'),
//         centerTitle: true,
//         backgroundColor: Colors.red[600],
//         foregroundColor: Colors.white,
//       ),

//       // body: Row(
//       //   mainAxisAlignment: MainAxisAlignment.center,
//       //   crossAxisAlignment: CrossAxisAlignment.end,
//       //   children: [
//       //     Text('Hello World'),

//       //     TextButton(
//       //       onPressed: () {},
//       //       style: TextButton.styleFrom(
//       //         backgroundColor: Colors.amber,
//       //         foregroundColor: Colors.white,
//       //       ),
//       //       child: Text('Click me'),
//       //     ),

//       //     Container(
//       //       color: Colors.cyan,
//       //       padding: EdgeInsets.all(30),
//       //       child: Text('Inside Container'),
//       //     ),
//       //   ],
//       // ),

//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.end,
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           Row(
//             children: [
//               Text('hello'),
//               Text(' world'),
//             ],
//           ),
//           Container(
//             padding: EdgeInsets.all(20),
//             color: Colors.cyan,
//             child: Text('One'),
//           ),
//           Container(
//             padding: EdgeInsets.all(40),
//             color: Colors.pinkAccent,
//             child: Text('Two'),
//           ),
//           Container(
//             padding: EdgeInsets.all(40),
//             color: Colors.amber,
//             child: Text('Three'),
//           ),
//         ],
//       ),

//       floatingActionButton: FloatingActionButton(
//         onPressed: () {},
//         backgroundColor: Colors.red[600],
//         foregroundColor: Colors.white,
//         child: Text('Click'),
//       ),
//     );
//   }
// }

// ===== ADDING EXPANDED WIDGET ROWS & COLUMNS TO PROJECT =====
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My first app'),
        centerTitle: true,
        backgroundColor: Colors.red[600],
        foregroundColor: Colors.white,
      ),
      body: Row(
        children: [
          Expanded(
            flex: 2,
            child: Image.asset('assets/splash-1.jpg'),
            
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: EdgeInsets.all(30),
              color: Colors.cyan,
              child: Text('1'),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: EdgeInsets.all(30),
              color: Colors.pinkAccent,
              child: Text('2'),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: EdgeInsets.all(30),
              color: Colors.amber,
              child: Text('3'),
            ),
          ),
        ],
      ),


      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.red[600],
        foregroundColor: Colors.white,
        child: Text('Click'),
      ),
    );
  }
}
