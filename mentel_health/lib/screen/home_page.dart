import 'package:flutter/material.dart';
import 'package:mentel_health/utility/mood_tile.dart';

// --------------------------------------------------------------
// HOME PAGE
// --------------------------------------------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1E88E5), // Blue top background
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ------------------- HEADER -------------------
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hi, Jared!',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text('23 Jan, 2021',
                            style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.notifications, color: Colors.white),
                    )
                  ],
                ),
              ),

              // ------------------- WHITE CONTAINER -------------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Search bar
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        prefixIcon: Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Mood section
                    const Text('How do you feel?',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        MoodTile(emoji: '😞', label: 'Badly'),
                        MoodTile(emoji: '🙂', label: 'Fine'),
                        MoodTile(emoji: '😊', label: 'Well'),
                        MoodTile(emoji: '😁', label: 'Excellent'),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // Exercises
                    const Text('Exercises',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 15),

                    ExerciseCard(
                      icon: Icons.favorite,
                      title: 'Speaking skills',
                      subtitle: '16 Exercises',
                      color: Colors.pinkAccent,
                    ),
                    ExerciseCard(
                      icon: Icons.menu_book_rounded,
                      title: 'Reading speed',
                      subtitle: '8 Exercises',
                      color: Colors.blueAccent,
                    ),
                    ExerciseCard(
                      icon: Icons.self_improvement,
                      title: 'Meditation',
                      subtitle: '10 Exercises',
                      color: Colors.orangeAccent,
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






