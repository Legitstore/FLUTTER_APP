import 'package:flutter/material.dart';
import 'package:new_mental_health_app/partials/custom_bottom_navbar.dart';
import 'package:new_mental_health_app/widgets/constants.dart';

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
      title: 'Mental Health Bottom Navbar',
      theme: ThemeData(
        textTheme: Theme.of(context).textTheme.apply(bodyColor: kPrimaryColor),
        visualDensity: VisualDensity.adaptivePlatformDensity,        
      ),
      home: CustomBottomNavbar(),
    );
  }
}

