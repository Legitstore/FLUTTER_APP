import 'package:flutter/material.dart';
import 'package:mental_wellness_ui/constants.dart';
import 'package:mental_wellness_ui/utility/emotion_tile.dart';

class CustomMoodTile extends StatelessWidget {
  const CustomMoodTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          EmotionTile(emoji: '😟', label: "Badly",),
          EmotionTile(emoji: '😊', label: "Fine",),
          EmotionTile(emoji: '😁', label: "Well",),
          EmotionTile(emoji: '😆', label: "Excellent",),
        ],
      ),
    );
  }
}

















