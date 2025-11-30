import 'package:flutter/material.dart';
import 'package:mental_wellness_ui/constants.dart';


class EmotionTile extends StatelessWidget {
  const EmotionTile({
    super.key, required this.emoji, required this.label,
  });

  final String emoji;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: kPrimaryTextColor,
            borderRadius: BorderRadius.circular(10)                    
          ),
          child: Text(emoji, style: TextStyle(fontSize: 33),),
        ),
        SizedBox(height: 3,),
        Text(
          label,
          style: TextStyle(color: kWhiteColor.withOpacity(0.8)),
        )
      ],
    );
  }
}

















