import 'package:flutter/material.dart';
import 'package:mental_wellness_ui/constants.dart';
import 'package:mental_wellness_ui/screen/home/body.dart';
// import 'package:mental_wellness_ui/screen/home/custom_bottom_nav_bar.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(child: Body()),   
    
    
    );
  }
}


















