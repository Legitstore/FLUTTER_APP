import 'package:flutter/material.dart';
import 'package:news_app_ui/screens/home/models/news_item.dart';
import 'package:news_app_ui/screens/home/components/apple_news_carousel.dart';
import 'package:news_app_ui/screens/home/discover_screen.dart';
import 'package:news_app_ui/screens/home/news/news_tile.dart';
import 'package:news_app_ui/widgets/constants.dart';

class Body extends StatelessWidget {
  Body({super.key});

  final List<NewsItem> newsList = [
    NewsItem(
      category: "Sport",
      title: "What Training Do Volleyball Players Need?",
      image:
          "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800",
      author: "McKindney",
      date: "Nov 14, 2025",
      avatar:
          "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600",
    ),
    NewsItem(
      category: "Education",
      title: "What Training Do Volleyball Players Need?",
      image:
          "https://images.unsplash.com/photo-1761839256545-4268b03606c0?w=600",
      author: "McKindney",
      date: "Nov 14, 2025",
      avatar:
          "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=600",
    ),
    NewsItem(
      category: "Technology",
      title: "What Training Do Volleyball Players Need?",
      image:
          "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800",
      author: "McKindney",
      date: "Nov 14, 2025",
      avatar:
          "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600",
    ),
    NewsItem(
      category: "World",
      title: "What Training Do Volleyball Players Need?",
      image:
          "https://images.unsplash.com/photo-1761839256545-4268b03606c0?w=600",
      author: "McKindney",
      date: "Nov 14, 2025",
      avatar:
          "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=600",
    ),
    NewsItem(
      category: "Sport",
      title: "What Training Do Volleyball Players Need?",
      image:
          "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800",
      author: "McKindney",
      date: "Nov 14, 2025",
      avatar:
          "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600",
    ),
    NewsItem(
      category: "Sport",
      title: "What Training Do Volleyball Players Need?",
      image:
          "https://images.unsplash.com/photo-1761839256545-4268b03606c0?w=600",
      author: "McKindney",
      date: "Nov 14, 2025",
      avatar:
          "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=600",
    ),
    NewsItem(
      category: "Sport",
      title: "What Training Do Volleyball Players Need?",
      image:
          "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800",
      author: "McKindney",
      date: "Nov 14, 2025",
      avatar:
          "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600",
    ),
    NewsItem(
      category: "Sport",
      title: "What Training Do Volleyball Players Need?",
      image:
          "https://images.unsplash.com/photo-1761839256545-4268b03606c0?w=600",
      author: "McKindney",
      date: "Nov 14, 2025",
      avatar:
          "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=600",
    ),
  ];


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: kDefaultPadding,
            vertical: kDefaultPadding / 2,
          ),
          child: Column(
            children: [
              // ? REUSEABLE HEADLINE
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Breaking News",
                    style: TextStyle(
                      color: kTextColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DiscoverScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "View all",
                      style: TextStyle(
                        color: kPrimaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),

              AppleNewsCarousel(),
              SizedBox(height: 15),

              //? RECOMMENDATION HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Recommendation",
                    style: TextStyle(
                      color: kTextColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DiscoverScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "View all",
                      style: TextStyle(
                        color: kPrimaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),

              // SizedBox(height: 10),
            ],
          ),
        ),

        // ? NEWS CARD SECTION
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
            child: ListView.builder(
              itemCount: newsList.length,
              itemBuilder: (context, index) {
                return NewsTile(item: newsList[index]);
              },
            ),
          ),
        ),

        // Expanded(
        //   child: Padding(
        //     padding: EdgeInsets.only(
        //     left: kDefaultPadding,
        //     right: kDefaultPadding,
        //   ),
        //     child: ListView(
        //       // shrinkWrap: true,
        //       children: [
        //         Container(
        //           margin: EdgeInsets.only(bottom: 10),
        //           child: Row(
        //             crossAxisAlignment: CrossAxisAlignment.start,
        //             children: [
        //               ClipRRect(
        //                 borderRadius: BorderRadius.circular(12),
        //                 child: Image.network(
        //                   'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800',
        //                   height: 90,
        //                   width: 90,
        //                   fit: BoxFit.cover,
        //                 ),
        //               ),
        //               SizedBox(width: 12),

        //               Expanded(
        //                 child: Column(
        //                   crossAxisAlignment: CrossAxisAlignment.start,
        //                   children: [
        //                     Text(
        //                       'Sport',
        //                       style: TextStyle(color: Colors.grey, fontSize: 12),
        //                     ),
        //                     SizedBox(height: 5),
        //                     Text(
        //                       'What Training Do Vollyball Players Need?',
        //                       style: TextStyle(
        //                         color: kTextColor,
        //                         fontWeight: FontWeight.bold,
        //                         fontSize: 15,

        //                         // letterSpacing: .1
        //                       ),
        //                     ),

        //                     SizedBox(height: 6),
        //                     Row(
        //                       children: [
        //                         CircleAvatar(
        //                           radius: 10,
        //                           backgroundImage: NetworkImage(
        //                             'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600',
        //                           ),
        //                         ),
        //                         SizedBox(width: 6),
        //                         Text(
        //                           'McKindney',
        //                           style: TextStyle(
        //                             color: Colors.grey,
        //                             fontSize: 12,
        //                           ),
        //                         ),
        //                         SizedBox(width: 8),
        //                         Text(
        //                           '•',
        //                           style: TextStyle(
        //                             color: Colors.grey,
        //                             fontSize: 12,
        //                             fontWeight: FontWeight.bold,
        //                           ),
        //                         ),
        //                         SizedBox(width: 6),
        //                         Text(
        //                           'Nov 14, 2025',
        //                           style: TextStyle(
        //                             color: Colors.grey,
        //                             fontSize: 12,
        //                           ),
        //                         ),
        //                       ],
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //             ],
        //           ),
        //         ),

        //         Container(
        //           margin: EdgeInsets.only(bottom: 10),
        //           child: Row(
        //             crossAxisAlignment: CrossAxisAlignment.start,
        //             children: [
        //               ClipRRect(
        //                 borderRadius: BorderRadius.circular(12),
        //                 child: Image.network(
        //                   'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800',
        //                   height: 90,
        //                   width: 90,
        //                   fit: BoxFit.cover,
        //                 ),
        //               ),
        //               SizedBox(width: 12),

        //               Expanded(
        //                 child: Column(
        //                   crossAxisAlignment: CrossAxisAlignment.start,
        //                   children: [
        //                     Text(
        //                       'Sport',
        //                       style: TextStyle(color: Colors.grey, fontSize: 12),
        //                     ),
        //                     SizedBox(height: 5),
        //                     Text(
        //                       'What Training Do Vollyball Players Need?',
        //                       style: TextStyle(
        //                         color: kTextColor,
        //                         fontWeight: FontWeight.bold,
        //                         fontSize: 15,

        //                         // letterSpacing: .1
        //                       ),
        //                     ),

        //                     SizedBox(height: 6),
        //                     Row(
        //                       children: [
        //                         CircleAvatar(
        //                           radius: 10,
        //                           backgroundImage: NetworkImage(
        //                             'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600',
        //                           ),
        //                         ),
        //                         SizedBox(width: 6),
        //                         Text(
        //                           'McKindney',
        //                           style: TextStyle(
        //                             color: Colors.grey,
        //                             fontSize: 12,
        //                           ),
        //                         ),
        //                         SizedBox(width: 8),
        //                         Text(
        //                           '•',
        //                           style: TextStyle(
        //                             color: Colors.grey,
        //                             fontSize: 12,
        //                             fontWeight: FontWeight.bold,
        //                           ),
        //                         ),
        //                         SizedBox(width: 6),
        //                         Text(
        //                           'Nov 14, 2025',
        //                           style: TextStyle(
        //                             color: Colors.grey,
        //                             fontSize: 12,
        //                           ),
        //                         ),
        //                       ],
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //             ],
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
      ],
    );
  }
}
