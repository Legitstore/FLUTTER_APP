import 'package:breaking_news_app/screens/discovery/news_horizontal_card.dart';
import 'package:breaking_news_app/screens/home/components/details_page.dart';
import 'package:breaking_news_app/screens/home/components/news_list_tile.dart';
import 'package:breaking_news_app/screens/home/discovery/category_filter.dart';
import 'package:breaking_news_app/screens/home/models/news_data.dart';
import 'package:breaking_news_app/screens/home/models/news_model.dart';
import 'package:breaking_news_app/widgets/constants.dart';
import 'package:breaking_news_app/widgets/custom_search.dart';
import 'package:breaking_news_app/widgets/custom_title.dart';
import 'package:flutter/material.dart';

class DiscoveryScreen extends StatefulWidget {
  const DiscoveryScreen({super.key});

  @override
  State<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends State<DiscoveryScreen> {
  String selectedCategory = "All";

  // Start with all news
  List<NewsModel> filteredNews = forYouNews;
  List<NewsModel> filteredRegularNews = regularNews;

  // void filterNews(String category) {
  //   setState(() {
  //     selectedCategory = category;

  //     if (category == "All") {
  //       filteredNews = forYouNews;
  //     } else {
  //       filteredNews = forYouNews.where((news) {
  //         return news.category.toLowerCase() ==
  //             category.toLowerCase();
  //       }).toList();
  //     }
  //   });
  // }

  void filterNews(String category) {
    setState(() {
      selectedCategory = category;

      if (category == "All") {
        filteredNews = forYouNews; // horizontal cards
        filteredRegularNews = regularNews; // vertical list
      } else {
        filteredNews = forYouNews.where((news) {
          return news.category.toLowerCase() == category.toLowerCase();
        }).toList();

        filteredRegularNews = regularNews.where((news) {
          return news.category.toLowerCase() == category.toLowerCase();
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ❌ NOT SCROLLABLE
            // ?  DISCOVERY HEAD
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: kPadding15,
                vertical: kPadding15,
              ),
              child: Column(
                children: [
                  Center(
                    child: Text(
                      "Discover",
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: kBlackColor,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                    ),
                  ),
                  SizedBox(height: 15),

                  // ? SEARCH
                  CustomSearch(),
                  SizedBox(height: 15),

                  // ? CUSTOM CATEGORY FILTER
                  CategoryFilter(onCategorySelected: filterNews),
                  SizedBox(height: 15),
                ],
              ),
            ),

            // ✅ EVERYTHING BELOW SCROLLS
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // ? HORIZONTAL FOR YOU, ALL NEWS LIST
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(filteredNews.length, (index) {
                          final news = filteredNews[index];
                          return NewsHorizontalCard(
                            size: size,
                            news: news,
                            press: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetailsPage(news: news),
                                ),
                              );
                            },
                          );
                        }),
                      ),
                    ),

                    SizedBox(height: 15),

                    // ? RECOMMENDATION HEADER
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: kPadding15,
                      ),
                      child: CustomTitle(title: "Latest News"),
                    ),

                    // ? NEWS LIST (normal vertical list)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: kPadding15,
                      ),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: filteredRegularNews.length,
                        itemBuilder: (context, index) {
                          final news = filteredRegularNews[index];
                          return NewsListTile(
                            news: news,
                            press: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailsPage(news: news),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}







// class DiscoveryScreen extends StatelessWidget {
//   const DiscoveryScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;

//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             // ❌ NOT SCROLLABLE
//             // ?  DISCOVERY HEAD
//             Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: kPadding15,
//                 vertical: kPadding15,
//               ),
//               child: Column(
//                 children: [
//                   Center(
//                     child: Text(
//                       "Discover",
//                       style: Theme.of(context).textTheme.headlineSmall
//                           ?.copyWith(
//                             color: kBlackColor,
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 1.5,
//                           ),
//                     ),
//                   ),
//                   SizedBox(height: 15),

//                   // ? SEARCH
//                   CustomSearch(),
//                   SizedBox(height: 15),

//                   // ? CUSTOM CATEGORY FILTER
//                   CategoryFilter(),
//                   SizedBox(height: 15),
//                 ],
//               ),
//             ),

//             // ✅ EVERYTHING BELOW SCROLLS
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     // ? HORIZONTAL FOR YOU, ALL NEWS LIST
//                     SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child: Row(
//                         children: List.generate(forYouNews.length, (index) {
//                           final news = forYouNews[index];
//                           return NewsHorizontalCard(
//                             size: size,
//                             news: news,
//                             press: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (_) => DetailsPage(news: news),
//                                 ),
//                               );
//                             },
//                           );
//                         }),
//                       ),
//                     ),

//                     // // ? HORIZONTAL FOR YOU, ALL NEWS LIST
//                     // SingleChildScrollView(
//                     //   scrollDirection: Axis.horizontal,
//                     //   child: Row(
//                     //     children: [
//                     //       ListView.builder(
//                     //         shrinkWrap: true,
//                     //         itemCount: forYouNews.length,
//                     //         itemBuilder: (context, index) {
//                     //           final news = forYouNews[index];
//                     //           return NewsHorizontalCard(
//                     //             size: size,
//                     //             news: news,
//                     //             press: () {
//                     //               Navigator.push(context, MaterialPageRoute(builder: (context) =>
//                     //               DetailsPage(news: news)));
//                     //             }
//                     //           );
//                     //         },
//                     //       ),
//                     //     ],
//                     //   ),
//                     // ),

//                     // SingleChildScrollView(
//                     //   scrollDirection: Axis.horizontal,
//                     //   child: Row(
//                     //     children: [
//                     //       // CARD 1
//                     //       Container(
//                     //         margin: EdgeInsets.symmetric(
//                     //           horizontal: kPadding10,
//                     //           vertical: kPadding10,
//                     //         ),
//                     //         width: size.width * 0.6,
//                     //         decoration: BoxDecoration(
//                     //           color: kWhiteColor,
//                     //           borderRadius: BorderRadius.circular(12),
//                     //           boxShadow: [
//                     //             BoxShadow(
//                     //               offset: Offset(0, 16),
//                     //               blurRadius: 16,
//                     //               color: kBlackColor.withOpacity(.25),
//                     //             ),
//                     //           ],
//                     //         ),
//                     //         child: Column(
//                     //           children: [
//                     //             ClipRRect(
//                     //               borderRadius: BorderRadius.circular(12),
//                     //               child: SizedBox(
//                     //                 height: 250,
//                     //                 width: size.width,
//                     //                 child: Image.network(
//                     //                   "https://plus.unsplash.com/premium_photo-1661909267383-58991abdca51?w=600",
//                     //                   fit: BoxFit.cover,
//                     //                 ),
//                     //               ),
//                     //             ),
//                     //             Padding(
//                     //               padding: const EdgeInsets.symmetric(
//                     //                 horizontal: kPadding15,
//                     //                 vertical: kPadding15,
//                     //               ),
//                     //               child: Column(
//                     //                 children: [
//                     //                   Text(
//                     //                     "Killing of teacher and humans assault set jittery france",
//                     //                     style: TextStyle(
//                     //                       fontSize: 15,
//                     //                       fontWeight: FontWeight.bold,
//                     //                       color: kBlackColor,
//                     //                       letterSpacing: .5,
//                     //                     ),
//                     //                   ),
//                     //                   SizedBox(height: 9),
//                     //                   Row(
//                     //                     mainAxisAlignment:
//                     //                         MainAxisAlignment.spaceBetween,
//                     //                     children: [
//                     //                       Row(
//                     //                         children: [
//                     //                           CircleAvatar(
//                     //                             radius: 10,
//                     //                             backgroundImage: NetworkImage(
//                     //                               "https://images.unsplash.com/photo-1594608661623-aa0bd3a69d98?w=600",
//                     //                             ),
//                     //                           ),
//                     //                           SizedBox(width: 6),
//                     //                           Text(
//                     //                             "World News",
//                     //                             style: const TextStyle(
//                     //                               color: Colors.grey,
//                     //                               fontSize: 13,
//                     //                             ),
//                     //                           ),
//                     //                         ],
//                     //                       ),
//                     //                       Text(
//                     //                         "170 Read",
//                     //                         style: const TextStyle(
//                     //                           color: Colors.grey,
//                     //                           fontSize: 13,
//                     //                         ),
//                     //                       ),
//                     //                     ],
//                     //                   ),
//                     //                 ],
//                     //               ),
//                     //             ),
//                     //           ],
//                     //         ),
//                     //       ),

//                     //       // CARD 2
//                     //       Container(
//                     //         margin: EdgeInsets.symmetric(
//                     //           horizontal: kPadding10,
//                     //           vertical: kPadding10,
//                     //         ),
//                     //         width: size.width * 0.6,
//                     //         decoration: BoxDecoration(
//                     //           color: kWhiteColor,
//                     //           borderRadius: BorderRadius.circular(12),
//                     //           boxShadow: [
//                     //             BoxShadow(
//                     //               offset: Offset(0, 16),
//                     //               blurRadius: 16,
//                     //               color: kBlackColor.withOpacity(.25),
//                     //             ),
//                     //           ],
//                     //         ),
//                     //         child: Column(
//                     //           children: [
//                     //             ClipRRect(
//                     //               borderRadius: BorderRadius.circular(12),
//                     //               child: SizedBox(
//                     //                 height: 250,
//                     //                 width: size.width,
//                     //                 child: Image.network(
//                     //                   "https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=600",
//                     //                   fit: BoxFit.cover,
//                     //                 ),
//                     //               ),
//                     //             ),
//                     //             Padding(
//                     //               padding: const EdgeInsets.symmetric(
//                     //                 horizontal: kPadding15,
//                     //                 vertical: kPadding15,
//                     //               ),
//                     //               child: Column(
//                     //                 children: [
//                     //                   Text(
//                     //                     "Killing of teacher and humans assault set jittery france",
//                     //                     style: TextStyle(
//                     //                       fontSize: 15,
//                     //                       fontWeight: FontWeight.bold,
//                     //                       color: kBlackColor,
//                     //                       letterSpacing: .5,
//                     //                     ),
//                     //                   ),
//                     //                   SizedBox(height: 9),
//                     //                   Row(
//                     //                     mainAxisAlignment:
//                     //                         MainAxisAlignment.spaceBetween,
//                     //                     children: [
//                     //                       Row(
//                     //                         children: [
//                     //                           CircleAvatar(
//                     //                             radius: 10,
//                     //                             backgroundImage: NetworkImage(
//                     //                               "https://images.unsplash.com/photo-1594608661623-aa0bd3a69d98?w=600",
//                     //                             ),
//                     //                           ),
//                     //                           SizedBox(width: 6),
//                     //                           Text(
//                     //                             "Tech News",
//                     //                             style: const TextStyle(
//                     //                               color: Colors.grey,
//                     //                               fontSize: 13,
//                     //                             ),
//                     //                           ),
//                     //                         ],
//                     //                       ),
//                     //                       Text(
//                     //                         "100 Read",
//                     //                         style: const TextStyle(
//                     //                           color: Colors.grey,
//                     //                           fontSize: 13,
//                     //                         ),
//                     //                       ),
//                     //                     ],
//                     //                   ),
//                     //                 ],
//                     //               ),
//                     //             ),
//                     //           ],
//                     //         ),
//                     //       ),
//                     //     ],
//                     //   ),
//                     // ),
//                     SizedBox(height: 15),

//                     // ? RECOMMENDATION HEADER
//                     Padding(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: kPadding15,
//                       ),
//                       child: CustomTitle(title: "Latest News"),
//                     ),

//                     // ? NEWS LIST (normal vertical list)
//                     Padding(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: kPadding15,
//                       ),
//                       child: ListView.builder(
//                         shrinkWrap: true,
//                         physics: NeverScrollableScrollPhysics(),
//                         itemCount: regularNews.length,
//                         itemBuilder: (context, index) {
//                           final news = regularNews[index];
//                           return NewsListTile(
//                             news: news,
//                             press: () => Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => DetailsPage(news: news),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );

//     // return Scaffold(
//     //   body: SafeArea(
//     //     child: Column(
//     //       children: [
//     //         Padding(
//     //           padding: EdgeInsets.symmetric(
//     //             horizontal: kPadding15,
//     //             vertical: kPadding15,
//     //           ),
//     //           child: Column(
//     //             children: [
//     //               // ?  DISCOVERY HEAD
//     //               Center(
//     //                 child: Text(
//     //                   "Discover",
//     //                   style: Theme.of(context).textTheme.headlineSmall
//     //                       ?.copyWith(
//     //                         color: kBlackColor,
//     //                         fontWeight: FontWeight.bold,
//     //                         letterSpacing: 1.5,
//     //                       ),
//     //                 ),
//     //               ),

//     //               SizedBox(height: 15),

//     //               // ? SEARCH BAR
//     //               CustomSearch(),

//     //               SizedBox(height: 15),

//     //               //? CATEGORY LIST
//     //               CategoryFilter(),

//     //               SizedBox(height: 15),

//     //               // ? FOR YOU, ALL NEWS LIST
//     //               SingleChildScrollView(
//     //                 scrollDirection: Axis.horizontal,
//     //                 child: Row(
//     //                   children: [
//     //                     Container(
//     //                       margin: EdgeInsets.symmetric(
//     //                         horizontal: kPadding10,
//     //                         vertical: kPadding10,
//     //                       ),
//     //                       // width: 350,
//     //                       width: size.width * 0.6,
//     //                       decoration: BoxDecoration(
//     //                         color: kWhiteColor,
//     //                         borderRadius: BorderRadius.circular(12),
//     //                         boxShadow: [
//     //                           BoxShadow(
//     //                             offset: Offset(0, 16),
//     //                             blurRadius: 16,
//     //                             color: kBlackColor.withOpacity(.25),
//     //                           ),
//     //                         ],
//     //                       ),
//     //                       child: Column(
//     //                         children: [
//     //                           ClipRRect(
//     //                             borderRadius: BorderRadius.circular(12),
//     //                             child: SizedBox(
//     //                               height: 250,
//     //                               width: size.width,
//     //                               child: Image.network(
//     //                                 "https://plus.unsplash.com/premium_photo-1661909267383-58991abdca51?w=600",
//     //                                 fit: BoxFit.cover,
//     //                               ),
//     //                             ),
//     //                           ),

//     //                           Padding(
//     //                             padding: const EdgeInsets.symmetric(
//     //                               horizontal: kPadding15,
//     //                               vertical: kPadding15,
//     //                             ),
//     //                             child: Column(
//     //                               children: [
//     //                                 Text(
//     //                                   "Killing of teacher and humans assault set jittery france",
//     //                                   style: TextStyle(
//     //                                     fontSize: 15,
//     //                                     fontWeight: FontWeight.bold,
//     //                                     color: kBlackColor,
//     //                                     letterSpacing: .5,
//     //                                   ),
//     //                                 ),
//     //                                 SizedBox(height: 9),

//     //                                 Row(
//     //                                   mainAxisAlignment:
//     //                                       MainAxisAlignment.spaceBetween,
//     //                                   children: [
//     //                                     Row(
//     //                                       children: [
//     //                                         CircleAvatar(
//     //                                           radius: 10,
//     //                                           backgroundImage: NetworkImage(
//     //                                             "https://images.unsplash.com/photo-1594608661623-aa0bd3a69d98?w=600",
//     //                                           ),
//     //                                         ),

//     //                                         SizedBox(width: 6),
//     //                                         Text(
//     //                                           "World News",
//     //                                           style: const TextStyle(
//     //                                             color: Colors.grey,
//     //                                             fontSize: 13,
//     //                                           ),
//     //                                         ),
//     //                                       ],
//     //                                     ),
//     //                                     Text(
//     //                                       "170 Read",
//     //                                       // "",
//     //                                       style: const TextStyle(
//     //                                         color: Colors.grey,
//     //                                         fontSize: 13,
//     //                                       ),
//     //                                     ),
//     //                                   ],
//     //                                 ),
//     //                               ],
//     //                             ),
//     //                           ),
//     //                         ],
//     //                       ),
//     //                     ),

//     //                     Container(
//     //                       margin: EdgeInsets.symmetric(
//     //                         horizontal: kPadding10,
//     //                         vertical: kPadding10,
//     //                       ),
//     //                       // width: 350,
//     //                       width: size.width * 0.6,
//     //                       decoration: BoxDecoration(
//     //                         color: kWhiteColor,
//     //                         borderRadius: BorderRadius.circular(12),
//     //                         boxShadow: [
//     //                           BoxShadow(
//     //                             offset: Offset(0, 16),
//     //                             blurRadius: 16,
//     //                             color: kBlackColor.withOpacity(.25),
//     //                           ),
//     //                         ],
//     //                       ),
//     //                       child: Column(
//     //                         children: [
//     //                           ClipRRect(
//     //                             borderRadius: BorderRadius.circular(12),
//     //                             child: SizedBox(
//     //                               height: 250,
//     //                               width: size.width,
//     //                               child: Image.network(
//     //                                 "https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=600",
//     //                                 fit: BoxFit.cover,
//     //                               ),
//     //                             ),
//     //                           ),

//     //                           Padding(
//     //                             padding: const EdgeInsets.symmetric(
//     //                               horizontal: kPadding15,
//     //                               vertical: kPadding15,
//     //                             ),
//     //                             child: Column(
//     //                               children: [
//     //                                 Text(
//     //                                   "Killing of teacher and humans assault set jittery france",
//     //                                   style: TextStyle(
//     //                                     fontSize: 15,
//     //                                     fontWeight: FontWeight.bold,
//     //                                     color: kBlackColor,
//     //                                     letterSpacing: .5,
//     //                                   ),
//     //                                 ),
//     //                                 SizedBox(height: 9),

//     //                                 Row(
//     //                                   mainAxisAlignment:
//     //                                       MainAxisAlignment.spaceBetween,
//     //                                   children: [
//     //                                     Row(
//     //                                       children: [
//     //                                         CircleAvatar(
//     //                                           radius: 10,
//     //                                           backgroundImage: NetworkImage(
//     //                                             "https://images.unsplash.com/photo-1594608661623-aa0bd3a69d98?w=600",
//     //                                           ),
//     //                                         ),

//     //                                         SizedBox(width: 6),
//     //                                         Text(
//     //                                           "Tech News",
//     //                                           style: const TextStyle(
//     //                                             color: Colors.grey,
//     //                                             fontSize: 13,
//     //                                           ),
//     //                                         ),
//     //                                       ],
//     //                                     ),
//     //                                     Text(
//     //                                       "100 Read",
//     //                                       // "",
//     //                                       style: const TextStyle(
//     //                                         color: Colors.grey,
//     //                                         fontSize: 13,
//     //                                       ),
//     //                                     ),
//     //                                   ],
//     //                                 ),
//     //                               ],
//     //                             ),
//     //                           ),
//     //                         ],
//     //                       ),
//     //                     ),
//     //                   ],
//     //                 ),
//     //               ),

//     //               SizedBox(height: 15),
//     //               //? RECOMMENDATION HEADER
//     //               CustomTitle(title: "Lastest News"),

//     //             ],
//     //           ),
//     //         ),

//     //         // ? NEWS CARD SECTION
//     //         Expanded(
//     //           child: Padding(
//     //             padding: const EdgeInsets.only(
//     //               right: kPadding15,
//     //               left: kPadding15,
//     //             ),
//     //             // padding: const EdgeInsets.all(8.0),
//     //             child: ListView.builder(
//     //               itemCount: regularNews.length,

//     //               itemBuilder: (context, index) {
//     //                 final news = regularNews[index];
//     //                 return NewsListTile(
//     //                   news: news,
//     //                   press: () => Navigator.push(
//     //                     context,
//     //                     MaterialPageRoute(
//     //                       builder: (context) =>
//     //                           DetailsPage(news: news), // Pass the news object
//     //                     ),
//     //                   ),
//     //                 );
//     //               },
//     //             ),
//     //           ),
//     //         ),
//     //       ],
//     //     ),
//     //   ),
//     // );
//   }
// }




