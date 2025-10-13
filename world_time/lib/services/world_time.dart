import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';



class WorldTime {
  String location; // Location name for the UI
  String time = ''; // initialise to empty to satisfy Dart non-nullable
  String flag; // url to an asset flag icon
  String url; // location for api endpoint
  bool isDaytime = true; // true or false if daytime or not

  WorldTime({required this.location, required this.flag, required this.url});

  Future<void> getTime() async {
    try {

      final response = await http.get(
        Uri.parse(
          'https://timeapi.io/api/Time/current/zone?timeZone=$url',
        ),
      );

      final data = jsonDecode(response.body);

      // ====== GET PROPERTIES FROM DATA ======
      String datetime = data['dateTime'];

      // your API does NOT return currentUtcOffset in this endpoint
      // so just skip offset math and use datetime directly
      // bool dstActive = data['dstActive'] ?? false;
      // print('DST Active: $dstActive');

      // ===== CREATE A DATETIME OBJECT =====
      DateTime now = DateTime.parse(datetime);

      // Set daytime or not
      isDaytime = now.hour >= 6 && now.hour < 20 ? true : false;

      // ===== SET TIME PROPERTY =====
      // time = now.toString();
      time = DateFormat.jm().format(now);
    }
    catch (e) {
      print('caught error: $e');
      time = 'could not get time data';
    }
  }
}
















// class WorldTime {
//   String location; // Location name for the UI
//   String time; // the time in the location
//   String flag; // url to an asset flag icon
//   String url; // location for api endpoint

//   WorldTime({required this.location, required this.flag, required this.url});

//   Future<void> getTime() async {
//     final response = await http.get(
//       Uri.parse(
//         'https://timeapi.io/api/Time/current/zone?timeZone=$url',
        
//       ),
//     );

//     final data = jsonDecode(response.body);

//     // ====== GET PROPERTIES FROM DATA ======
//     String datetime = data['dateTime'];
//     final offsetData = data['currentUtcOffset'] ?? {};
//     int offsetHours = offsetData['hours'] ?? 0;
//     int offsetMinutes = offsetData['minutes'] ?? 0;
//     String offset = '+${offsetHours.toString().padLeft(2, '0')}:${offsetMinutes.toString().padLeft(2, '0')}'.substring(1,3); 

//     bool dstActive = data['dstActive'];
//     print('DST Active: $dstActive');


//     // ===== CREATE A DATETIME OBJECT =====
//     DateTime now = DateTime.parse(datetime);
//     now = now.add(Duration(hours: int.parse(offset)));

//     // ===== SET TIME PROPERTY =====
//     time = now.toString();

//   }


// }


