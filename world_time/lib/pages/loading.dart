import 'package:flutter/material.dart';
import 'package:world_time/services/world_time.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

// ===============  START ===============

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  void setupWorldTime() async {
    WorldTime instance = WorldTime(
      location: 'Berlin',
      flag: 'germany.png',
      url: 'Europe/Berlin',
    );
    await instance.getTime();
    Navigator.pushReplacementNamed(
      context,
      '/home',
      arguments: {
        'location': instance.location,
        'flag': instance.flag,
        'time': instance.time,
        'isDaytime': instance.isDaytime,
      },
    );
  }

  @override
  void initState() {
    super.initState();
    setupWorldTime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900,
      // body: Center(
      //   child: SpinKitRotatingCircle(color: Colors.white, size: 150.0),
      // ),
      // body: Center(
      //   child: CircularProgressIndicator(
      //     color: Colors.white, // spinner color
      //     strokeWidth: 3.0, // thickness of the circle
      //   ),
      // ),
      body: Center(
        child: SpinKitThreeBounce(color: Colors.white, size: 50.0),
      ),
    );
  }
}


// ===============  END =============== 

// // ===============  START ===============

// class Loading extends StatefulWidget {
//   const Loading({super.key});

//   @override
//   State<Loading> createState() => _LoadingState();
// }

// class _LoadingState extends State<Loading> {

//   String time = 'loading';
 
//   void setupWorldTime() async {
//     WorldTime instance = WorldTime(location: 'Berlin', flag: 'germany.png', url: 'Europe/Berlin');
//     await instance.getTime();
//     print(instance.time);
//     setState(() {
//       time = instance.time;
//     });
//   }

//   @override
//   void initState() {
//     super.initState();
//     setupWorldTime();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: EdgeInsets.all(50),
//         child: Text(time),
//       ),
//     );
//   }
// }


// // ===============  END =============== 





















// =============== TESTING START ===============
// class Loading extends StatefulWidget {
//   const Loading({super.key});

//   @override
//   State<Loading> createState() => _LoadingState();
// }

// class _LoadingState extends State<Loading> {

//   // void getData() async {
//     // final response = await http.get(
//     //   Uri.parse('https://jsonplaceholder.typicode.com/todos/1'),
//       // headers: {'User-Agent': 'Mozilla/5.0', 'Accept': 'application/json'},
//     // );

//   //   print(response.body);
//   //   print('Status code: ${response.statusCode}');
//   // }

//   void getData() async {
//     final response = await http.get(
//       Uri.parse('https://jsonplaceholder.typicode.com/todos/1'),
//       headers: {'User-Agent': 'Mozilla/5.0', 'Accept': 'application/json'},
//     );
//     final data = jsonDecode(response.body);

//     print(data);
//     // print('Title: ${data['title']}');
//     // print('Body: ${data['body']}');
//   }

//   @override
//   void initState() {
//     super.initState();
//     getData();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(body: Text('Loading Screen'));
//   }
// }

// =============== TESTING END ===============

// ===============  START ===============

// class Loading extends StatefulWidget {
//   const Loading({super.key});

//   @override
//   State<Loading> createState() => _LoadingState();
// }

// class _LoadingState extends State<Loading> {
  // void getTime() async {
  //   // / ====== MAKE THE REQUEST ======
  //   final response = await http.get(
  //     Uri.parse(
        // 'https://timeapi.io/api/Time/current/zone?timeZone=Africa/Lagos',
  //       'https://timeapi.io/api/Time/current/zone?timeZone=Europe/London',
  //     ),
  //   );

  //   final data = jsonDecode(response.body);

  //   print(data);
  //   // print('DateTime: ${data['dateTime']}');
  //   // print('TimeZone: ${data['timeZone']}');
  // }


  // void getTime() async {
  //   final response = await http.get(
  //     Uri.parse(
  //       'https://timeapi.io/api/Time/current/zone?timeZone=America/Chicago',
  //     ),
  //   );

  //   final data = jsonDecode(response.body);

  //   // ====== GET PROPERTIES FROM DATA ======
  //   String datetime = data['dateTime'];
  //   final offsetData = data['currentUtcOffset'] ?? {};
  //   int offsetHours = offsetData['hours'] ?? 0;
  //   int offsetMinutes = offsetData['minutes'] ?? 0;
  //   String offset = '+${offsetHours.toString().padLeft(2, '0')}:${offsetMinutes.toString().padLeft(2, '0')}'.substring(1,3); 

  //   bool dstActive = data['dstActive'];
  //   print('DST Active: $dstActive');

  //   // print(datetime);
  //   print(offset);

  //   // ===== CREATE A DATETIME OBJECT =====
  //   DateTime now = DateTime.parse(datetime);
  //   now = now.add(Duration(hours: int.parse(offset)));
  //   print(now);

  // }



//   @override
//   void initState() {
//     super.initState();
//     setupWorldTime();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(body: Text('Loading Screen'));
//   }
// }


// ===============  END =============== 

















