import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:mental_wellness_ui/constants.dart';
import 'package:mental_wellness_ui/screen/home/components/feelings.dart';
import 'package:mental_wellness_ui/utility/exercise_card.dart';

class CustomExerciseTile extends StatelessWidget {
  const CustomExerciseTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        // padding: EdgeInsets.symmetric(vertical: kDefaultPadding,),
        decoration: BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
    
        // ! the main body
        child: Column(
          children: [
            SizedBox(
              height: 50,
              child: HowYouFeel(
                label: "Exercises",
                color: kOffBlackColor,
              ),
            ),
            SizedBox(height: 15),
        
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: kDefaultPadding,
                    vertical: 10
                  ),
                  child: Column(
                    children: [
                            
                      ListView(
                        shrinkWrap: true,
                        children: [
                          ExerciseCard(
                            title: "Speaking skills",
                            color: Colors.orange,
                            icon: MdiIcons.heart,
                            numOfExercise: 16,
                             isPrimary: true, // ✅ First one highlighted
                          ),
                          ExerciseCard(
                            title: "Reading speed",
                            color: Colors.blue,
                            icon: MdiIcons.account,
                            numOfExercise: 8,
                          ),
                          ExerciseCard(
                            title: "Writing Skill",
                            color: Colors.pink,
                            icon: MdiIcons.star,
                            numOfExercise: 16,
                          ),
                          ExerciseCard(
                            title: "Learning skills",
                            color: Colors.green,
                            icon: MdiIcons.dotsHorizontalCircle,
                            numOfExercise: 16,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}






