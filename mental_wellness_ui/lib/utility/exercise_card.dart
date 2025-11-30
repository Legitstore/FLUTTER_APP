import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:mental_wellness_ui/constants.dart';

class ExerciseCard extends StatelessWidget {
  const ExerciseCard({
    super.key, required this.color, required this.icon, required this.title, required this.numOfExercise,  this.isPrimary = false,
  });

  final Color color;
  final IconData icon;
  final String title;
  final int numOfExercise;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        // color: kWhiteColor,
        color: isPrimary ? kWhiteColor : Colors.transparent, // ✅ Change bg
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: kTextLightColor),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 10),
            blurRadius: 55,
            color: kPrimaryColor.withOpacity(0.2),
            
          ),
        ],
      ),
    
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color,
              // color: Colors.orange,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: kWhiteColor, size: 16,),
            // child: Icon(MdiIcons.heart, color: kWhiteColor, size: 16,),
          ),
    
          SizedBox(width: 10),
          Expanded(
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      // "$title",
                      // "Speaking skills",
                      style: TextStyle(
                        color: kOffBlackColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      // "16 Exercises",
                      '$numOfExercise, Exercises',
                      // "16 Exercises",
                      style: TextStyle(
                        color: kTextColor,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
    
                Icon(
                  MdiIcons.dotsHorizontal,
                  color: kTextLightColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


































