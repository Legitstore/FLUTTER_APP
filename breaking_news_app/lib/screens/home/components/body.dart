import 'package:breaking_news_app/screens/home/components/details_page.dart';
import 'package:breaking_news_app/screens/home/components/news_list_tile.dart';
import 'package:breaking_news_app/screens/home/models/news_data.dart';
import 'package:breaking_news_app/widgets/article_news_carousel.dart';
import 'package:breaking_news_app/widgets/constants.dart';
import 'package:breaking_news_app/widgets/custom_title.dart';
import 'package:flutter/material.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: kDefaultPadding,
            vertical: kPadding10,
          ),
          child: Column(
            children: [
              // ? REUSEABLE HEADLINE
              CustomTitle(title: "Breaking News"),

              SizedBox(height: 10),

              //?  CAROUSEL NEWS DISPLAY
              ArticleNewsCarousel(),

              SizedBox(height: 15),

              // //? RECOMMENDATION HEADER
              CustomTitle(title: "Recommendation"),
            ],
          ),
        ),

        // ? NEWS CARD SECTION
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: kPadding15, left: kPadding15),
            // padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              itemCount: regularNews.length,

              itemBuilder: (context, index) {
                final news = regularNews[index];
                return NewsListTile(
                  news: news,
                  press: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          DetailsPage(news: news), // Pass the news object
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      
      
      ],
    );
  }
}
