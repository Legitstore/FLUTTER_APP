import 'package:flutter/material.dart';
import 'package:mentel_health/utility/category_box.dart';


// --------------------------------------------------------------
// CATEGORY PAGE
// --------------------------------------------------------------
class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1E88E5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Hi, Jared!',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold)),
                    CircleAvatar(
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.notifications, color: Colors.white),
                    )
                  ],
                ),
              ),

              // White section
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Title
                    Text('Category',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600)),
                    SizedBox(height: 20),

                    // Categories Grid
                    Wrap(
                      spacing: 15,
                      runSpacing: 15,
                      children: const [
                        CategoryBox(title: 'Relationship', color: Colors.purple),
                        CategoryBox(title: 'Career', color: Colors.blue),
                        CategoryBox(title: 'Education', color: Colors.orange),
                        CategoryBox(title: 'Other', color: Colors.red),
                      ],
                    ),
                    SizedBox(height: 25),

                    // Consultant section
                    Text('Consultant',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600)),
                    SizedBox(height: 15),

                    ConsultantTile(
                      name: 'Bobby Singer',
                      category: 'Education',
                      imageUrl:
                          'https://randomuser.me/api/portraits/men/44.jpg',
                    ),
                    ConsultantTile(
                      name: 'Dean Winchester',
                      category: 'Career',
                      imageUrl:
                          'https://randomuser.me/api/portraits/men/46.jpg',
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}




























