// import 'package:flutter/material.dart';

// class Home extends StatefulWidget {
//   const Home({super.key});

//   @override
//   State<Home> createState() => _HomeState();
// }

// class _HomeState extends State<Home> {
//   Map data = {};

//   @override
//   Widget build(BuildContext context) {
//     // final data = ModalRoute.of(context).settings.arguments;
//     // print(data)
//     // Safely extract arguments
//     final args = data.isNotEmpty
//         ? data
//         : ModalRoute.of(context)?.settings.arguments;
//     if (args != null && args is Map) {
//       data = args;
//     }

//     print(data); // debug print

//     // set background
//     String bgImage = data['isDaytime'] ? 'day.png' : 'night.png';
//     final bgColor = data['isDaytime']
//         ? const Color(0xFF38A1F7)
//         : Colors.indigo[700];

//     return Scaffold(
//       backgroundColor: bgColor,
//       body: SafeArea(
//         child: Container(
//           decoration: BoxDecoration(
//             image: DecorationImage(
//               image: AssetImage('assets/images/$bgImage'),
//               fit: BoxFit.cover,
//             ),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(0, 120.0, 0, 0),
//             child: Column(
//               children: [
//                 TextButton.icon(
//                   onPressed: () async {
//                     dynamic result = await Navigator.pushNamed(
//                       context,
//                       '/location',
//                     );
//                     if (result != null && result is Map) {
//                       setState(() {
//                         data = {
//                           'time': result['time'],
//                           'location': result['location'],
//                           'daytime': result['daytime'],
//                           'flag': result['flag'],
//                         };
//                       });
//                     }
//                   },
//                   icon: Icon(
//                     Icons.edit_location,
//                     color: Colors.grey.shade300,
//                     size: 20,
//                   ),
//                   label: Text(
//                     'Edit Location',
//                     style: TextStyle(color: Colors.grey.shade300, fontSize: 18),
//                   ),
//                 ),
//                 SizedBox(height: 20.0),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       data['location'],
//                       style: TextStyle(
//                         fontSize: 28.0,
//                         letterSpacing: 2.0,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 20.0),
//                 Text(
//                   data['time'],
//                   style: TextStyle(fontSize: 66.0, color: Colors.white),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Map data = {};

  @override
  Widget build(BuildContext context) {
    // Safely extract arguments
    final args = data.isNotEmpty
        ? data
        : (ModalRoute.of(context)?.settings.arguments as Map?) ?? {};

    if (args.isNotEmpty) {
      data = args;
    }

    print('Home data: $data'); // Debug print

    // handle null safely with fallback values
    bool isDaytime = data['isDaytime'] ?? data['daytime'] ?? true;
    String bgImage = isDaytime ? 'day.png' : 'night.png';
    final bgColor = isDaytime ? const Color(0xFF38A1F7) : Colors.indigo[700];

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/$bgImage'),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 120.0, 0, 0),
            child: Column(
              children: [
                TextButton.icon(
                  onPressed: () async {
                    dynamic result = await Navigator.pushNamed(context, '/location');
                    
                    if (!mounted) return; // 🔥 Prevent setState on unmounted widget

                    if (result != null && result is Map) {
                      setState(() {
                        data = {
                          'time': result['time'],
                          'location': result['location'],
                          'isDaytime': result['isDaytime'] ?? result['daytime'],
                          'flag': result['flag'],
                        };
                      });
                    }
                  },
                  icon: Icon(
                    Icons.edit_location,
                    color: Colors.grey.shade300,
                    size: 20,
                  ),
                  label: Text(
                    'Edit Location',
                    style: TextStyle(
                      color: Colors.grey.shade300,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(height: 20.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      data['location'] ?? '',
                      style: const TextStyle(
                        fontSize: 28.0,
                        letterSpacing: 2.0,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),
                Text(
                  data['time'] ?? '',
                  style: const TextStyle(
                    fontSize: 66.0,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
