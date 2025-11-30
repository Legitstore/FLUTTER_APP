import 'package:flutter/material.dart';
import 'package:mental_wellness_ui/constants.dart';
import 'package:mental_wellness_ui/screen/home/components/custom_header.dart';
import 'package:mental_wellness_ui/screen/home/components/custom_search_bar.dart';
import 'package:mental_wellness_ui/screen/home/components/feelings.dart';
import 'package:mental_wellness_ui/utility/custom_exercise_tile.dart';
import 'package:mental_wellness_ui/utility/custom_mood_tile.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //? header with the username
        CustomHeader(),
        SizedBox(height: 5),

        // ? SEARCH BAR AREA
        CustomSearchBar(),
        SizedBox(height: 5),
        // SizedBox(height: 18),

        // ? How do you feel section
        HowYouFeel(label: "How do you feel", color: kWhiteColor),
        // SizedBox(height: 8),

        // ? Emotion section
        CustomMoodTile(),
        // SizedBox(height: 9),
        SizedBox(height: 20),

        // ? EXERCISES SECTION
        CustomExerciseTile(),
      
      
      ],
    );
  }
}














































