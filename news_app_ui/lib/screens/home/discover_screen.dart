import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:news_app_ui/screens/home/models/news_item.dart';
import 'package:news_app_ui/screens/home/components/category_filter.dart';
import 'package:news_app_ui/screens/home/news/news_tile.dart';
import 'package:news_app_ui/widgets/constants.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class DiscoverScreen extends StatelessWidget {
  DiscoverScreen({super.key});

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
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: AppBar(
        backgroundColor: kWhiteColor,
        surfaceTintColor: Colors.transparent, // 👈 stop color shifting
        elevation: 0,
        scrolledUnderElevation: 0, // 👈 no change on scroll
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: kTextLightColor,
            // backgroundColor: const Color(0xF8E6EBEF),
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(MdiIcons.chevronLeft, color: kTextColor),
            ),
          ),
        ),
      ),

      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: kDefaultPadding,
              vertical: kDefaultPadding / 2,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ? DISCOVERY HEAD
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Discover",
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(
                            color: kTextColor,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "News from all around the world",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),

                SizedBox(height: 15),

                // ? SEARCH BAR
                Container(
                  height: 45,
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 1),
                  decoration: BoxDecoration(
                    color: kTextLightColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 2,
                        offset: Offset(0, 2),
                        color: kWhiteColor,
                      ),
                    ],
                  ),
                  child: TextField(
                    style: TextStyle(color: kTextColor, fontSize: 12),
                    decoration: InputDecoration(
                      hintText: "Search",
                      prefixIcon: Icon(
                        PhosphorIconsRegular.magnifyingGlass,
                        color: kGreyColor,
                        size: 24,
                      ),
                      prefixIconConstraints: BoxConstraints(
                        minHeight: 0,
                        minWidth: 0,
                      ),
                      suffixIcon: Icon(
                        Icons.tune,
                        color: kTextColor.withOpacity(.5),
                      ),
                      suffixIconConstraints: BoxConstraints(
                        minHeight: 0,
                        minWidth: 0,
                      ),
                      hintStyle: TextStyle(color: kGreyColor),
                      border: InputBorder.none,
                    ),
                  ),
                ),

                SizedBox(height: 15),

                //? CATEGORY LIST
                CategoryFilter(),

                // SingleChildScrollView(
                //   scrollDirection: Axis.horizontal,
                //   child: Row(
                //     children: [
                //       TextButton(
                //         style: TextButton.styleFrom(
                //           backgroundColor: kPrimaryColor,
                //         ),
                //         onPressed: () {},
                //         child: Text(
                //           "All",
                //            style: TextStyle(
                //             color: kWhiteColor
                //           ),
                //         ),
                //       ),
                //       SizedBox(width: 9,),
                //       TextButton(
                //         style: TextButton.styleFrom(
                //           backgroundColor: kTextLightColor,
                //           // foregroundColor: kWhiteColor,
                //         ),
                //         onPressed: () {},
                //         child: Text(
                //           "Politic",
                //           style: TextStyle(
                //             color: kGreyColor
                //           ),
                //         ),
                //       ),
                //       SizedBox(width: 9,),
                //       TextButton(
                //         style: TextButton.styleFrom(
                //           backgroundColor: kTextLightColor,
                //           // foregroundColor: kWhiteColor,
                //         ),
                //         onPressed: () {},
                //         child: Text(
                //           "Sport",
                //           style: TextStyle(
                //             color: kGreyColor
                //           ),
                //         ),
                //       ),
                //       SizedBox(width: 9,),
                //       TextButton(
                //         style: TextButton.styleFrom(
                //           backgroundColor: kTextLightColor,
                //           // foregroundColor: kWhiteColor,
                //         ),
                //         onPressed: () {},
                //         child: Text(
                //           "Education",
                //           style: TextStyle(
                //             color: kGreyColor
                //           ),
                //         ),
                //       ),
                //       SizedBox(width: 9,),
                //       TextButton(
                //         style: TextButton.styleFrom(
                //           backgroundColor: kTextLightColor,
                //           // foregroundColor: kWhiteColor,
                //         ),
                //         onPressed: () {},
                //         child: Text(
                //           "World",
                //           style: TextStyle(
                //             color: kGreyColor
                //           ),
                //         ),
                //       ),
                //       SizedBox(width: 9,),
                //       TextButton(
                //         style: TextButton.styleFrom(
                //           backgroundColor: kTextLightColor,
                //           // foregroundColor: kWhiteColor,
                //         ),
                //         onPressed: () {},
                //         child: Text(
                //           "Technology",
                //           style: TextStyle(
                //             color: kGreyColor
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
              ],
            ),
          ),

          SizedBox(height: 10),
          // ? LISTVIEW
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
          //       left: kDefaultPadding,
          //       right: kDefaultPadding,
          //     ),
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
          //                       style: TextStyle(
          //                         color: Colors.grey,
          //                         fontSize: 12,
          //                       ),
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
          //                   'https://images.unsplash.com/photo-1761839256545-4268b03606c0?w=600',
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
          //                       style: TextStyle(
          //                         color: Colors.grey,
          //                         fontSize: 12,
          //                       ),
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
          //                             'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=600',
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
      ),
    );
  }
}
