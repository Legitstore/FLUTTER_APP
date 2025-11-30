import 'package:flutter/material.dart';
import 'package:mental_wellness_ui/constants.dart';
import 'package:mental_wellness_ui/screen/categories/components/body.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(child: Body()),
    );
  }
}




























