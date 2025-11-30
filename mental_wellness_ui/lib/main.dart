import 'package:flutter/material.dart';
import 'package:mental_wellness_ui/constants.dart';
import 'package:mental_wellness_ui/screen/home/custom_bottom_nav_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mental Wellness',
      theme: ThemeData(
        textTheme: Theme.of(context).textTheme.apply(bodyColor: kPrimaryColor),   
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: CustomBottomNavBar(),
      // home: HomeScreen(),
      
    );
  }
}




















