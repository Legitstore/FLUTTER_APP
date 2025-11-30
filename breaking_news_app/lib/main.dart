import 'package:breaking_news_app/screens/home/events/custom_bottom_navbar.dart';
import 'package:breaking_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';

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
      title: 'News App',
      theme: ThemeData(
        textTheme: Theme.of(context).textTheme.apply(bodyColor: kWhiteColor),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: CustomBottomNavbar(),
    );
  }
}















