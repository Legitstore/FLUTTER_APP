import 'package:breaking_news_app/screens/home/components/details_page.dart';
import 'package:breaking_news_app/screens/home/components/news_list_tile.dart';
import 'package:breaking_news_app/screens/home/discovery/category_filter.dart';
import 'package:breaking_news_app/screens/home/models/news_data.dart';
import 'package:breaking_news_app/screens/home/models/news_model.dart';
import 'package:breaking_news_app/widgets/constants.dart';
import 'package:breaking_news_app/widgets/custom_search.dart';
import 'package:flutter/material.dart';



class Body extends StatefulWidget {
  const Body({super.key});

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  String selectedCategory = "All";


  // Start with all news
  List<NewsModel> filteredNews = regularNews;


   void filterNews(String category) {
    setState(() {
      selectedCategory = category;

      if (category == "All") {
        filteredNews = regularNews;
      } else {
        filteredNews = regularNews.where((news) {
          return news.category.toLowerCase() ==
              category.toLowerCase();
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: kDefaultPadding,
            vertical: kPadding10,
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
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: kBlackColor,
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
              CustomSearch(),

              SizedBox(height: 15),

              //? CATEGORY LIST
              CategoryFilter(onCategorySelected: filterNews,),

            ],
          ),
        ),


        SizedBox(height: 10),
        // ? NEWS CARD SECTION
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: kPadding15, left: kPadding15),
            // padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              itemCount: filteredNews.length,

              itemBuilder: (context, index) {
                final news = filteredNews[index];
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










// class Body extends StatelessWidget {
//   const Body({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Padding(
//           padding: EdgeInsets.symmetric(
//             horizontal: kDefaultPadding,
//             vertical: kPadding10,
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // ? DISCOVERY HEAD
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Discover",
//                     style: Theme.of(context).textTheme.headlineLarge?.copyWith(
//                       color: kBlackColor,
//                       fontWeight: FontWeight.bold,
//                       letterSpacing: 1.5,
//                     ),
//                   ),
//                   SizedBox(height: 2),
//                   Text(
//                     "News from all around the world",
//                     style: TextStyle(color: Colors.grey),
//                   ),
//                 ],
//               ),

//               SizedBox(height: 15),

//               // ? SEARCH BAR
//               CustomSearch(),

//               SizedBox(height: 15),

//               //? CATEGORY LIST
//               CategoryFilter(),

//             ],
//           ),
//         ),


//         SizedBox(height: 10),
//         // ? NEWS CARD SECTION
//         Expanded(
//           child: Padding(
//             padding: const EdgeInsets.only(right: kPadding15, left: kPadding15),
//             // padding: const EdgeInsets.all(8.0),
//             child: ListView.builder(
//               itemCount: regularNews.length,

//               itemBuilder: (context, index) {
//                 final news = regularNews[index];
//                 return NewsListTile(
//                   news: news,
//                   press: () => Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) =>
//                           DetailsPage(news: news), // Pass the news object
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
      
//       ],
//     );
//   }
// }




















