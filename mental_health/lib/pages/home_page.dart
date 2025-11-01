import 'package:flutter/material.dart';
import 'package:mental_health/utility/emoticon_face.dart';
import 'package:mental_health/utility/exercise_tile.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[800],
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 35, vertical: 25),
              child: Column(
                children: [
                  // ? greetings
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hi EasyTech!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '17 Oct, 2025',
                            style: TextStyle(color: Colors.blue[300]),
                          ),
                        ],
                      ),

                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue[600],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.notifications, color: Colors.white),
                      ),
                    ],
                  ),

                  //? Search bar
                  SizedBox(height: 25),
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue[600],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: Colors.white),

                        SizedBox(width: 5),

                        Text('Search', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),

                  //? How do you feel?
                  SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'How do you feel?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Icon(Icons.more_horiz, color: Colors.white),
                    ],
                  ),

                  SizedBox(height: 25),

                  //? Four different faces
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          EmoticonFace(emoticonface: '😟'),

                          SizedBox(height: 8),
                          Text(
                            'Badly',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          EmoticonFace(emoticonface: '😀'),

                          SizedBox(height: 8),
                          Text(
                            'Fine',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          EmoticonFace(emoticonface: '🙂'),

                          SizedBox(height: 8),
                          Text(
                            'Well',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          EmoticonFace(emoticonface: '😄'),

                          SizedBox(height: 8),
                          Text(
                            'Excellent',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 25),

            Expanded(
              child: Container(
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30)
                  ),
                ),

                child: Column(
                  children: [
                    SizedBox(height: 25,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        
                        Text(
                          'Exercises',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        Icon(Icons.more_horiz)
                      ],
                    ),

                    SizedBox(height: 16,),
                    Expanded(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          ExerciseTile(
                            icon: Icons.favorite,
                            exerciesName: 'Speaking Skill',
                            numberOfExercise: 16,
                            color: Colors.orange,
                          ),
                          ExerciseTile(
                            icon: Icons.person,
                            exerciesName: 'Reading Skill',
                            numberOfExercise: 6,
                            color: Colors.green,
                          ),
                          ExerciseTile(
                            icon: Icons.star,
                            exerciesName: 'Writing Skill',
                            numberOfExercise: 16,
                            color: Colors.blue,
                          ),
                          ExerciseTile(
                            icon: Icons.pending,
                            exerciesName: 'Something Skill',
                            numberOfExercise: 16,
                            color: Colors.pink,
                          ),
                        ],
                      ),
                    )


                  ],
                ),


              ),
            ),

            // Expanded(
            //   child: SizedBox(
            //     width: double.infinity,
               
               
               
            //     child: Container(
                  
            //       decoration: BoxDecoration(
            //         color: Colors.white,
            //         borderRadius: BorderRadius.only(
            //           topLeft: Radius.circular(50),
            //           topRight: Radius.circular(50),
            //         ),
            //       ),

                  
            //       child: SingleChildScrollView(
            //         padding: EdgeInsets.all(25),
            //         child: Column(
                      
            //           children: [
            //             // SizedBox(height: 12,),

            //             // ?exercise heading
            //             Row(
            //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //               children: [
            //                 Text(
            //                   'Exercises',
            //                   style: TextStyle(
            //                     fontSize: 20,
            //                     fontWeight: FontWeight.bold
            //                   ),
            //                 ),
            //                 Icon(
            //                   Icons.more_horiz,
            //                 )
            //               ],
            //             ),

            //             //? List
            //             SizedBox(height: 16,),
                       
                        
            //             ListView(
            //               shrinkWrap: true,
            //               physics: NeverScrollableScrollPhysics(),
            //               children: [
            //                 ExerciseTile(),
            //                 ExerciseTile(),
            //                 ExerciseTile(),
            //                 ExerciseTile(),
            //               ],
            //             ),
                      
                      
            //           ],
            //         ),
            //       ),
            //     ),
              
                
              
              
            //   ),
            // ),




          ],
        ),
      ),
    );
  
  
  }
}
