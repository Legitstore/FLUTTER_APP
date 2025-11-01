import 'package:flutter/material.dart';
import 'package:mental_health/utility/cate_cards_list.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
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
                    topRight: Radius.circular(30),
                  ),
                ),

                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 25),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Category',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.more_horiz),
                        ],
                      ),
                  
                      SizedBox(height: 16),
                      Container(
                        // padding: EdgeInsets.all(10),
                        // decoration: BoxDecoration(
                        //   color: Colors.amber
                        // ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Card(
                                    color: Colors.deepPurpleAccent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: SizedBox(
                                      height: 90,
                                      child: Center(
                                        child: Text(
                                          'testing 1',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 30,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                  
                                Expanded(
                                  child: Card(
                                    color: Colors.blue,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: SizedBox(
                                      height: 90,
                                      child: Center(
                                        child: Text(
                                          'testing 2',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 30,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                  
                            Row(
                              children: [
                                Expanded(
                                  child: Card(
                                    color: Colors.orangeAccent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: SizedBox(
                                      height: 90,
                                      child: Center(
                                        child: Text(
                                          'testing 3',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 30,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                  
                                Expanded(
                                  child: Card(
                                    color: Colors.pinkAccent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: SizedBox(
                                      height: 90,
                                      child: Center(
                                        child: Text(
                                          'testing 4',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 30,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                  
                      SizedBox(height: 25),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Commerce',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.more_horiz),
                        ],
                      ),
                  
                      SizedBox(height: 16),
                  
                      ListView(
                        shrinkWrap: true,
                                        
                        children: [
                          CateCardsList(
                            cateCardName: 'Eddy Muffy',
                            subTileName: 'Speaking Skills',
                            // icon: Icons.person_2,
                            image: Image.asset('assets/images/avatar.jpg'),
                            color: Colors.orange,
                          ),
                          CateCardsList(
                            cateCardName: 'Eddy Muffy',
                            subTileName: 'Speaking Skills',
                            // icon: Icons.person_2,
                            image: Image.asset('assets/images/pastor1.jpg'),
                            color: Colors.green,
                          ),
                          CateCardsList(
                            cateCardName: 'Eddy Muffy',
                            subTileName: 'Speaking Skills',
                            // icon: Icons.person_2,
                            image: Image.asset('assets/images/avatar.jpg'),
                            color: Colors.blue,
                          ),
                          CateCardsList(
                            cateCardName: 'Eddy Muffy',
                            subTileName: 'Speaking Skills',
                            // icon: Icons.person_2,
                            image: Image.asset('assets/images/pastor1.jpg'),
                            color: Colors.pinkAccent,
                            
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
