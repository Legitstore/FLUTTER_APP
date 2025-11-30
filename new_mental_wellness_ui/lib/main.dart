import 'package:flutter/material.dart';
import 'package:new_mental_wellness_ui/pages/partials/bottom_navbar.dart';
import 'package:new_mental_wellness_ui/widgets/constants.dart';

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
      title: 'New Mental Health App',
      theme: ThemeData(
        textTheme: Theme.of(context).textTheme.apply(bodyColor: kPrimaryColor),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: CustomBottomNavbar(),
      // home: HomePage(),
    );
  }
}


