import 'package:flutter/material.dart';
import 'package:world_time/services/world_time.dart';

// ===================  RAW TYPE START  ========================
// class ChooseLocation extends StatefulWidget {
//   const ChooseLocation({super.key});

//   @override
//   State<ChooseLocation> createState() => _ChooseLocationState();
// }

// class _ChooseLocationState extends State<ChooseLocation> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[200],
//       appBar: AppBar(
//         backgroundColor: Colors.blue[900],
//         foregroundColor: Colors.white,
//         title: Text('Choose a Location'),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: Center(
//         child: Text('choose location screen'),
//       ),
//     );
//   }
// }

// ===================  RAW TYPE END  ========================

// ===================  COUNTER  START  ========================

// class ChooseLocation extends StatefulWidget {
//   const ChooseLocation({super.key});

//   @override
//   State<ChooseLocation> createState() => _ChooseLocationState();
// }

// class _ChooseLocationState extends State<ChooseLocation> {

//   int counter = 0;

//   @override
//   void initState() {
//     super.initState();
//     print('initState function ran');
//   }

//   @override
//   Widget build(BuildContext context) {
//     print('BuildContext function ran');
//     return Scaffold(
//       backgroundColor: Colors.grey[200],
//       appBar: AppBar(
//         backgroundColor: Colors.blue[900],
//         foregroundColor: Colors.white,
//         title: Text('Choose a Location'),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             setState(() {
//               counter += 1;
//             });
//           },
//           child: Text('counter is $counter'),
//         ),
//       ),
//     );
//   }
// }

// ===================  COUNTER  END  ========================

// ===================  ASYNC  START  ========================

class ChooseLocation extends StatefulWidget {
  const ChooseLocation({super.key});

  @override
  State<ChooseLocation> createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {
  // void getData() async {

  // =================== WITHOUT STRING START ===================

  // // simulate network request for a username
  // await Future.delayed(Duration(seconds: 3), () {
  //   print('Legit');
  // });

  // // simulate network request to get bio of the username
  // await Future.delayed(Duration(seconds: 2), () {
  //   print('Vegan, musician & egg collector');
  // });

  // =================== WITHOUT STRING END ===================

  //   // simulate network request for a username
  //   String username = await Future.delayed(Duration(seconds: 3), () {
  //     return 'Legit';
  //   });

  //   // simulate network request to get bio of the username
  //   String bio = await Future.delayed(Duration(seconds: 2), () {
  //     return 'Vegan, musician & egg collector';
  //   });

  //   print('$username - $bio');
  // }

  // @override
  // void initState() {
  //   super.initState();
  //   getData();
  //   print('hey there');
  // }

  List<WorldTime> locations = [
    WorldTime(url: 'Europe/London', location: 'London', flag: 'uk.png'),
    WorldTime(url: 'Europe/Berlin', location: 'Athens', flag: 'greece.png'),
    WorldTime(url: 'Africa/Cairo', location: 'Cairo', flag: 'egypt.png'),
    WorldTime(url: 'Africa/Nairobi', location: 'Nairobi', flag: 'kenya.png'),
    WorldTime(url: 'America/Chicago', location: 'Chicago', flag: 'usa.png'),
    WorldTime(url: 'America/New_York', location: 'New York', flag: 'usa.png'),
    WorldTime(url: 'Asia/Seoul', location: 'Seoul', flag: 'south_korea.png'),
    WorldTime(url: 'Asia/Jakarta', location: 'Jakarta', flag: 'indonesia.png'),
  ];

  void updateTime(index) async {
    // Show loading dialog while fetching
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );

    WorldTime instance = locations[index];
    await instance.getTime();
    // Close loading dialog first
    if (context.mounted) Navigator.pop(context);

    // Navigate back to home screen with data
    //navigate to home screen
    if (context.mounted) {
      Navigator.pop(context, {
        'location': instance.location,
        'flag': instance.flag,
        'time': instance.time,
        'isDaytime': instance.isDaytime,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
        title: Text('Choose a Location'),
        centerTitle: true,
        elevation: 0,
      ),

      // body: Center(
      //   child: Text('Choose location screen'),
      // ),
      body: ListView.builder(
        itemCount: locations.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 4),
            child: Card(
              child: ListTile(
                onTap: () {
                  // handle what happens when user taps this location
                  print(locations[index].location);
                  updateTime(index);
                },
                title: Text(locations[index].location),
                leading: CircleAvatar(
                  backgroundImage: AssetImage(
                    'assets/images/${locations[index].flag}',
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ===================  ASYNC  END  ========================
