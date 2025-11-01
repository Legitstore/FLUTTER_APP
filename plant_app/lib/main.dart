import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';
import 'package:plant_app/screens/home/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  // Widget build(BuildContext context) {
  //   return MaterialApp(
  //     debugShowCheckedModeBanner: false,
  //     title: 'Flutter Demo',
  //     // theme: ThemeData(
  //     //   scaffoldBackgroundColor: kBackgroundColor,
  //     //   primaryColor: kPrimaryColor,
  //     //   textTheme: Theme.of(context).textTheme.apply(bodyColor: kTextColor),
  //     //   visualDensity: VisualDensity.adaptivePlatformDensity,
  //     // ),
  //     theme: ThemeData(
  //       scaffoldBackgroundColor: kBackgroundColor,
  //       primaryColor: kPrimaryColor,
  //       appBarTheme: AppBarTheme(
  //         backgroundColor: kPrimaryColor,
  //         foregroundColor: Colors.white, // for icons/text
  //         elevation: 0,
  //       ),
  //       textTheme: Theme.of(context).textTheme.apply(bodyColor: kTextColor),
  //       visualDensity: VisualDensity.adaptivePlatformDensity,
  //     ),
  //     ),
  //     home: const HomeScreen(),
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: kBackgroundColor,
        primaryColor: kPrimaryColor,
        appBarTheme: AppBarTheme(
          backgroundColor: kPrimaryColor,
          foregroundColor: Colors.white, // For icons/text
          elevation: 0,
        ),
        textTheme: Theme.of(context).textTheme.apply(bodyColor: kTextColor),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const HomeScreen(),
    );
  }
}
