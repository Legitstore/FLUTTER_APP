// import 'package:cnn_news_app/models/news_data.dart';
import 'package:cnn_news_app/screens/bookmark/providers/bookmark_provider.dart';
// import 'package:cnn_news_app/models/news_models.dart';
// import 'package:cnn_news_app/screens/bookmark/model/bookmark_service.dart';
import 'package:cnn_news_app/screens/detail/detail_view_screen.dart';
import 'package:cnn_news_app/screens/home/components/news_tile.dart';
import 'package:cnn_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

// class BookmarkScreen extends StatefulWidget {
//   const BookmarkScreen({super.key});

//   @override
//   State<BookmarkScreen> createState() => _BookmarkScreenState();
// }

// class _BookmarkScreenState extends State<BookmarkScreen> {
//   List<NewsModel> bookmarkedNews = [];
//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadBookmarkedNews();
//   }

//   Future<void> _loadBookmarkedNews() async {
//     bookmarkedNews = await BookmarkService.getBookmarkedNews();
//     setState(() {
//       loading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: kWhiteColor,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // HEADER
//             Padding(
//               padding: EdgeInsets.all(kPadding15),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   // CircleAvatar(
//                   //   radius: 15,
//                   //   backgroundColor: kOffWhiteColor,
//                   //   child: IconButton(
//                   //     padding: EdgeInsets.zero,
//                   //     onPressed: () {},
//                   //     icon: Icon(
//                   //       MdiIcons.chevronLeft,
//                   //       size: 20,
//                   //       color: kBlackColor,
//                   //     ),
//                   //   ),
//                   // ),

//                   Text(
//                     "Saved News",
//                     style: TextStyle(
//                       color: kBlackColor,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                     ),
//                   ),

//                   CircleAvatar(
//                     radius: 15,
//                     backgroundColor: kOffWhiteColor,
//                     child: IconButton(
//                       padding: EdgeInsets.zero,
//                       onPressed: () {},
//                       icon: Icon(
//                         PhosphorIconsRegular.bell,
//                         size: 20,
//                         color: kBlackColor.withOpacity(.5),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             SizedBox(height: 10),

//             // MAIN SCROLL AREA
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: kPadding15),
                // child: loading
                //     ? Center(
                //         child: CircularProgressIndicator(color: kBlueColor),
                //       )
                //     : bookmarkedNews.isEmpty
                //     ? Center(
                //         child: Text(
                //           "No saved news yet.",
                //           style: TextStyle(
                //             color: kBlackColor.withOpacity(.6),
                //             fontSize: 14,
                //           ),
                //         ),
                //       )
//                     : ListView.builder(
//                         itemCount: bookmarkedNews.length,
//                         itemBuilder: (context, index) {
//                           final news = bookmarkedNews[index];
//                           return NewsTile(
//                             news: news,
//                             press: () => Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) =>
//                                     DetailViewScreen(news: news),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class BookmarkScreen extends StatelessWidget {
  const BookmarkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // HEADER
            Padding(
              padding: EdgeInsets.all(kPadding15),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Saved News",
                        style: TextStyle(
                          color: kBlackColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      CircleAvatar(
                        radius: 15,
                        backgroundColor: kOffWhiteColor,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          hoverColor: Colors.black12,
                          onPressed: () {},
                          icon: Icon(
                            PhosphorIconsRegular.bell,
                            size: 20,
                            color: kBlackColor.withOpacity(.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),

            // MAIN DETAILS SCROLL AREA
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: kPadding15,
                  right: kPadding15,
                ),

                // child: ListView.builder(
                //     shrinkWrap: true,
                //     itemCount: demoNews.length,

                //     itemBuilder: (context, index) {
                //       final news = demoNews[index];

                //       return NewsTile(
                //         news: news,
                //         press: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailViewScreen(news: news, ))),
                //       );
                //     },

                //   ),
                child: Consumer<BookmarkProvider>(
                  builder: (context, provider, _) {
                    
                    final saved = provider.bookmarked;

                    // // ? for spinner start
                    // final loading = provider.isLoading;

                    // // 1️⃣ LOADING STATE
                    // if (loading) {
                    //   return Center(
                    //     child: CircularProgressIndicator(color: kBlueColor),
                    //   );
                    // }


                    if (saved.isEmpty) {
                      return Center(
                        child: Text(
                          "No saved news yet.",
                          style: TextStyle(
                            color: kBlackColor.withOpacity(.6),
                            fontSize: 14,
                          ),
                        )
                      );
                    }

                    return ListView.builder(
                      itemCount: saved.length,
                      itemBuilder: (context, index) {
                        final news = saved[index];
                        return NewsTile(
                          news: news,
                          press: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetailViewScreen(news: news),
                            ),
                          ),
                          showSubTitle: false, // <-- hides the subtitle here
                        );
                      },
                    );
                  },
                ),
              
              
              ),
            ),
          ],
        ),
      ),
    );
  }
}
