
import 'package:article_app/screens/cards/news_card.dart';
import 'package:article_app/screens/components/category_filter.dart';
import 'package:article_app/screens/components/search_bar.dart';
import 'package:article_app/screens/models/news_model.dart';
import 'package:flutter/material.dart';

class DiscoverScreen extends StatelessWidget {
  final List<NewsItem> newsList = [
    NewsItem(
      category: 'Sports',
      title: 'What Training Do Volleyball Players Need?',
      author: 'McKindney',
      date: 'Feb 27,2023',
      // image: 'assets/volleyball.png',
      image: "https://images.unsplash.com/photo-1517649763962-0c623066013b?w=800",

    ),
    NewsItem(
      category: 'Education',
      title: 'Secondary school places: When do parents find out?',
      author: 'Rosemary',
      date: 'Feb 28,2023',
      // image: 'assets/school.png',
      image: "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800",
    //   image: NetworkImage("https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800")
    ),
    NewsItem(
      category: 'World',
      title: '6 Houses Destroyed In Massive Fire In Assam\'s K.',
      author: 'Aslam K.',
      date: 'Feb 27,2023',
      // image: 'assets/firefighter.png',
      image: 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800',
    ),
    NewsItem(
      category: 'World',
      title: 'At least 35 people killed in separate road crashes in AS',
      author: '',
      date: '',
      // image: 'assets/crash.png',
      // image: 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800',
      image: "https://images.unsplash.com/photo-1762838896748-12aba8c2a7b8?q=80&w=1800",
    ),
  ];

  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Text(
                'Discover',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const Text('News from all around the world'),
              const SizedBox(height: 16),
              const SearchBarWidget(),
              const SizedBox(height: 16),
              CategoryFilter(),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: newsList.length,
                  itemBuilder: (context, index) {
                    return NewsCard(newsItem: newsList[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

