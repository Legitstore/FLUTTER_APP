// import 'package:breaking_news_app/screens/home/components/details_page.dart';
// import 'package:breaking_news_app/screens/home/models/news_data.dart';
// import 'package:breaking_news_app/screens/home/models/news_model.dart';
// import 'package:breaking_news_app/widgets/constants.dart';
// import 'package:flutter/material.dart';
// import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

// class ArticleNewsCarousel extends StatefulWidget {
//   const ArticleNewsCarousel({super.key});

//   @override
//   _ArticleNewsCarouselState createState() => _ArticleNewsCarouselState();
// }

// class _ArticleNewsCarouselState extends State<ArticleNewsCarousel> {
//   // Page controller to manage scrolling behavior between pages
//   final PageController _controller = PageController(
//     viewportFraction: 0.86,
//     // initialPage: 2,
//   );

//   //* Tracks the current visible page index for indicator updates
//   int _currentPage = 0;

//   //? List of dummy news items (each one is a Map with its info)
//   // final List<Map<String, String>> newsItems = [
//   //   {
//   //     "category": "Sports",
//   //     "image":
//   //         "https://images.unsplash.com/photo-1605050825077-289f85b6cf43?w=600",
//   //     "source": "CNN Indonesia",
//   //     "time": "6 hours ago",
//   //     "title": "Alexander wears modified helmet in road races",
//   //   },
//   //   {
//   //     "category": "Education",
//   //     "image":
//   //         "https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=600",
//   //     "source": "CNBC",
//   //     "time": "1 hours ago",
//   //     "title": "killing of teacher and hamas assault set jittery france ",
//   //   },
//   //   {
//   //     "category": "World",
//   //     "image":
//   //         "https://plus.unsplash.com/premium_photo-1683141498413-cdfc0feccdb3?w=600",
//   //     "source": "BET⭐",
//   //     "time": "3 hours ago",
//   //     "title": "IPL Auction 2025, everything you need to know.",
//   //   },
//   // ];
  

 
//   @override
//   // void initState() {
//   //   super.initState();
//   //   _currentPage = 2;
//   //   WidgetsBinding.instance.addPostFrameCallback((_) {
//   //     _controller.jumpToPage(2);
//   //   });
//   // }
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // 🔹 Main carousel area
//         SizedBox(
//           height: 180, // total height of carousel section
//           child: PageView.builder(
//             controller: _controller,
//             // itemCount: newsItems.length,
//             itemCount: breakingNews.length,
//             //? update current page index when user scrolls
//             onPageChanged: (index) => setState(() => _currentPage = index),
//             itemBuilder: (context, index) {
//               return AnimatedBuilder(
//                 animation: _controller,
//                 builder: (context, child) {
//                   // default scale value
//                   double value = 1.0;

//                   //? if we have valid scroll position data, calculate scale difference
//                   // if (_controller.position.haveDimensions) {
//                   //   value = (_controller.page! - index).abs();

//                   //   //! 🔸 scale difference softened (1.0 vs 0.95)
//                   //   //! makes side cards slightly smaller but still visible
//                   //   value = (1 - (value * 0.09)).clamp(0.43, 1.0);
//                   // }

//                   if (_controller.hasClients &&
//                       _controller.position.haveDimensions) {
//                     value = (_controller.page! - index).abs();
//                     value = (1 - (value * 0.09)).clamp(0.43, 1.0);
//                   } else {
//                     // first frame fallback → proper spacing before scroll
//                     value = (index == 0) ? 1.0 : 0.91;
//                   }

//                   //! scale animation effect for center card
//                   return Center(
//                     child: SizedBox(
//                       height: Curves.easeOut.transform(value) * 220,
//                       child: Transform.scale(scale: value, child: child),
//                     ),
//                   );
//                 },
//                 //! build each card (image, text, overlay, etc.)
//                 // child: _buildNewsCard(newsItems[index]),
                
//                 child: _buildNewsCard(breakingNews[index]),
//               );
//             },
//           ),
//         ),

//         const SizedBox(height: 12),

//         //! 🔹 Page indicator (dots below carousel)
//         _buildIndicator(),
//       ],
//     );
//   }




//   // !🧱 Builds one card widget (image, gradient overlay, texts)
//   Widget _buildNewsCard(int index) {
//     final NewsModel news = breakingNews[index];
//     return BreakingNewsTile(
      
//       news: news,
//       press: () {
//         Navigator.push(context, MaterialPageRoute(builder: (context) => 
//         DetailsPage(news: news)));
//       },
      
//     );

 
//   }


//   // // !🧱 Builds one card widget (image, gradient overlay, texts)
//   // Widget _buildNewsCard(Map<String, String> index) {
//   //  final news = demoNews[index]
   
//   //   return BreakingNewsTile(
      
//   //     news: news,
//   //     press: () {
//   //       Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsPage(news: news)));
//   //     },
      
//   //   );

 
//   // }



//   // ! RAW🧱 Builds one card widget (image, gradient overlay, texts) 
//   // Widget _buildNewsCard(Map<String, String> item) {
   
   
//   //   return Container(
//   //     margin: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
//   //     decoration: BoxDecoration(
//   //       borderRadius: BorderRadius.circular(12),
//   //       boxShadow: [
//   //         BoxShadow(
//   //           color: kBlackColor.withOpacity(.12),
//   //           blurRadius: 16,
//   //           offset: Offset(0, 6),
//   //         ),
//   //       ],
//   //     ),
//   //     child: ClipRRect(
//   //       borderRadius: BorderRadius.circular(12),
//   //       child: Stack(
//   //         children: [
//   //           Positioned.fill(
//   //             child: Container(
//   //               height: 180,
//   //               color: kLightGreyColor,
//   //               child: Image.network(item["image"]!, fit: BoxFit.cover),
//   //             ),
//   //           ),

//   //           Positioned.fill(
//   //             child: Container(
//   //               decoration: BoxDecoration(
//   //                 gradient: LinearGradient(
//   //                   begin: Alignment.topCenter,
//   //                   end: Alignment.bottomCenter,
//   //                   colors: [
//   //                     Colors.transparent,
//   //                     Colors.black54,
//   //                     Colors.black87,
//   //                   ],
//   //                 ),
//   //               ),
//   //             ),
//   //           ),

//   //           // !🔹 Category label (e.g., "Sports")
//   //           Positioned(
//   //             top: 18,
//   //             left: 13,
//   //             child: Container(
//   //               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 4),
//   //               decoration: BoxDecoration(
//   //                 color: const Color(0xFF448AFF),
//   //                 borderRadius: BorderRadius.circular(16),
//   //               ),
//   //               child: Text(
//   //                item["category"]!,
//   //                 style: TextStyle(color: kWhiteColor, fontSize: 13),
//   //               ),
//   //             ),
//   //           ),

//   //           // !📰 Bottom text (source, time, title)
//   //           Positioned(
//   //             left: 13,
//   //             right: 13,
//   //             bottom: 18,
//   //             child: Column(
//   //               crossAxisAlignment: CrossAxisAlignment.start,
//   //               children: [
//   //                 // !🔸 Row for source name, verified icon, and time
//   //                 Row(
//   //                   crossAxisAlignment: CrossAxisAlignment.center,
//   //                   children: [
//   //                     Text(
//   //                       item["source"]!,
//   //                       style: TextStyle(
//   //                         color: kWhiteColor.withOpacity(.9),
//   //                         // fontWeight: FontWeight.w600,
//   //                         fontSize: 13,
//   //                       ),
//   //                     ),

//   //                     SizedBox(width: 4),


//   //                     Container(
//   //                       padding: const EdgeInsets.all(1),
//   //                       decoration: BoxDecoration(
//   //                         color: kBlueColor, // blue background
//   //                         shape: BoxShape.circle,
//   //                       ),
//   //                       child: Icon(
//   //                         MdiIcons.check,
//   //                         size: 13,
//   //                         color: Colors.white,
//   //                         fontWeight: FontWeight.bold, // white check
//   //                       ),
//   //                     ),

//   //                     SizedBox(width: 6),
//   //                     Text(
//   //                       "• ${item["time"]}",
//   //                       style: TextStyle(
//   //                         color: kWhiteColor.withOpacity(.7),
//   //                         fontSize: 12,
//   //                       ),
//   //                     ),
//   //                   ],
//   //                 ),
//   //                 SizedBox(height: 6),
//   //                 Text(
//   //                   item["title"]!,
//   //                   style: TextStyle(
//   //                     color: kWhiteColor,
//   //                     fontSize: 17,
//   //                     height: 1.2,
//   //                   ),
//   //                 ),
//   //               ],
//   //             ),
//   //           ),
//   //         ],
//   //       ),
//   //     ),
//   //   );

 
//   // }





//   // !🔵 Builds page indicator (small blue & gray dots)
//   Widget _buildIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(
//         breakingNews.length,
//         // newsItems.length,
//         (index) => AnimatedContainer(
//           duration: const Duration(milliseconds: 300),
//           margin: const EdgeInsets.symmetric(horizontal: 4),

//           // !🔸 Reduced active width for a cleaner look (was 22 → now 16)
//           width: _currentPage == index ? 16 : 8,
//           height: 8,

//           //! indicator colors & shape
//           decoration: BoxDecoration(
//             color: _currentPage == index ? Colors.blueAccent : Colors.grey[400],
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//       ),
//     );
//   }
// }




// class BreakingNewsTile extends StatelessWidget {
//   final NewsModel news;
  

//   final VoidCallback press;

//   const BreakingNewsTile({
//     super.key, required this.news, required this.press,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: press,
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: kBlackColor.withOpacity(.12),
//               blurRadius: 16,
//               offset: Offset(0, 6),
//             ),
//           ],
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(12),
//           child: Stack(
//             children: [
//               Positioned.fill(
//                 child: Container(
//                   height: 180,
//                   color: kLightGreyColor,
//                   child: Image.network(news.imageUrl, fit: BoxFit.cover),
//                   // child: Image.network(item["image"]!, fit: BoxFit.cover),
//                 ),
//               ),
      
//               Positioned.fill(
//                 child: Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         Colors.transparent,
//                         Colors.black54,
//                         Colors.black87,
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
      
//               // !🔹 Category label (e.g., "Sports")
//               Positioned(
//                 top: 18,
//                 left: 13,
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 15, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFF448AFF),
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: Text(
//                    news.category,
//                   //  item["category"]!,
//                     // "",
//                     style: TextStyle(color: kWhiteColor, fontSize: 13),
//                   ),
//                 ),
//               ),
      
//               // !📰 Bottom text (source, time, title)
//               Positioned(
//                 left: 13,
//                 right: 13,
//                 bottom: 18,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // !🔸 Row for source name, verified icon, and time
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Text(
//                           news.author,
//                           // item["source"]!,
//                           // "",
//                           style: TextStyle(
//                             color: kWhiteColor.withOpacity(.9),
//                             // fontWeight: FontWeight.w600,
//                             fontSize: 13,
//                           ),
//                         ),
      
//                         SizedBox(width: 4),
      
      
//                         Container(
//                           padding: const EdgeInsets.all(1),
//                           decoration: BoxDecoration(
//                             color: kBlueColor, // blue background
//                             shape: BoxShape.circle,
//                           ),
//                           child: Icon(
//                             MdiIcons.check,
//                             size: 13,
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold, // white check
//                           ),
//                         ),
      
//                         SizedBox(width: 6),
//                         Text(
//                           "• ${news.timeAgo}",
//                           // "• ${item["time"]}",
//                           // "",
//                           style: TextStyle(
//                             color: kWhiteColor.withOpacity(.7),
//                             fontSize: 12,
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 6),
//                     Text(
//                       news.title,
//                       // item["title"]!,
//                       // "",
//                       style: TextStyle(
//                         color: kWhiteColor,
//                         fontSize: 17,
//                         height: 1.2,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }











































// // import 'package:breaking_news_app/widgets/constants.dart';
// // import 'package:flutter/material.dart';
// // import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

// // class ArticleNewsCarousel extends StatefulWidget {
// //   const ArticleNewsCarousel({super.key});

// //   @override
// //   State<ArticleNewsCarousel> createState() => _ArticleNewsCarouselState();
// // }

// // class _ArticleNewsCarouselState extends State<ArticleNewsCarousel> {
// //   // Page controller to manage scrolling behavior between pages
// //   final PageController _controller = PageController(
// //     viewportFraction: 0.86,
// //     // initialPage: 2,
// //   );

// //   //* Tracks the current visible page index for indicator updates
// //   int _currentPage = 0;

// //     //? List of dummy news items (each one is a Map with its info)
//   // final List<Map<String, String>> newsItems = [
//   //   {
//   //     "category": "Sports",
//   //     "image":
//   //         "https://images.unsplash.com/photo-1605050825077-289f85b6cf43?w=600",
//   //     "source": "CNN Indonesia",
//   //     "time": "6 hours ago",
//   //     "title": "Alexander wears modified helmet in road races",
//   //   },
//   //   {
//   //     "category": "Education",
//   //     "image":
//   //         "https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=600",
//   //     "source": "CNBC",
//   //     "time": "1 hours ago",
//   //     "title": "killing of teacher and hamas assault set jittery france ",
//   //   },
//   //   {
//   //     "category": "World",
//   //     "image":
//   //         "https://plus.unsplash.com/premium_photo-1683141498413-cdfc0feccdb3?w=600",
//   //     "source": "BET⭐",
//   //     "time": "3 hours ago",
//   //     "title": "IPL Auction 2025, everything you need to know.",
//   //   },
//   // ];


// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         SizedBox(
// //           height: 180,
// //           child: PageView.builder(
// //             controller: _controller,
// //             itemCount: newsItems.length,
// //             itemBuilder: (context, index) {
// //               return AnimatedBuilder(
// //                 animation: _controller, 
// //                 builder: (context, child) {
// //                   double value = 1.0;

// //                   if (_controller.hasClients && _controller.position.haveDimensions){
// //                     value = (_controller.page! - index).abs();
// //                     value = (1 - (value * 0.9)).clamp(0.43, 1.0);
// //                   }else {
// //                     value = (index == 0) ? 1.0 : 0.91;
// //                   }

// //                   //! scale animation effect for center card
// //                   return Center(
// //                     child: SizedBox(
// //                       height: Curves.easeOut.transform(value) * 220,
// //                       child: Transform.scale(scale: value, child: child),
// //                     ),
// //                   );
// //                 },

// //                 //! build each card (image, text, overlay, etc.)
// //                 child: _buildNewsCard(newsItems[index]),
// //               );
// //             },
// //           ),
// //         ),

// //         const SizedBox(height: 12),

// //         //! 🔹 Page indicator (dots below carousel)
// //         _buildIndicator(),
// //       ],
// //     );
// //   }

  
// //    // !🧱 Builds one card widget (image, gradient overlay, texts)
// //   Widget _buildNewsCard(Map<String, String> item) {
// //     return Container(
// //       margin: EdgeInsets.symmetric(
// //         horizontal: 6,
// //         vertical: 8
// //       ),
// //       height: 180,
// //       decoration: BoxDecoration(
// //         borderRadius: BorderRadius.circular(12),
// //         boxShadow: [
// //           BoxShadow(
// //             color: kBlackColor.withOpacity(.12),
// //             blurRadius: 16,
// //             offset: Offset(0, 6),
// //           ),
// //         ],
// //       ),
// //       child: ClipRRect(
// //         borderRadius: BorderRadius.circular(12),
// //         child: Stack(
// //           children: [
// //             Container(
// //               height: 180,
// //               color: kLightGreyColor,
// //               child: Image.network(item["image"]!, fit: BoxFit.cover,),
// //             ),
    
// //             Positioned.fill(
// //               child: Container(
// //                 decoration: BoxDecoration(
// //                   gradient: LinearGradient(
// //                     begin: Alignment.topCenter,
// //                     end: Alignment.bottomCenter,
// //                     colors: [
// //                       Colors.transparent,
// //                       Colors.black54,
// //                       Colors.black87,
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //             ),
    
// //             // !🔹 Category label (e.g., "Sports")
// //             Positioned(
// //               top: 18,
// //               left: 13,
// //               child: Container(
// //                 padding: EdgeInsets.symmetric(
// //                   horizontal: 15,
// //                   vertical: 4,
// //                 ),
// //                 decoration: BoxDecoration(
// //                   color: const Color(0xFF448AFF),
// //                   borderRadius: BorderRadius.circular(16),
// //                 ),
// //                 child: Text(
// //                   item["category"]!,
// //                   style: TextStyle(color: kWhiteColor, fontSize: 13),
// //                 ),
// //               ),
// //             ),
    
// //             // !📰 Bottom text (source, time, title)
// //             Positioned(
// //               left: 13,
// //               right: 13,
// //               bottom: 18,
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   // !🔸 Row for source name, verified icon, and time
// //                   Row(
// //                     crossAxisAlignment: CrossAxisAlignment.center,
// //                     children: [
// //                       Text(
// //                         item["source"]!,
// //                         style: TextStyle(
// //                           color: kWhiteColor.withOpacity(.9),
// //                           // fontWeight: FontWeight.w600,
// //                           fontSize: 13,
// //                         ),
// //                       ),
    
// //                       SizedBox(width: 4),
                      
// //                       Container(
// //                         padding: const EdgeInsets.all(1),
// //                         decoration: BoxDecoration(
// //                           color: kBlueColor, // blue background
// //                           shape: BoxShape.circle,
// //                         ),
// //                         child: Icon(
// //                           MdiIcons.check,
// //                           size: 9,
// //                           color: Colors.white, 
// //                           fontWeight: FontWeight.bold,// white check
// //                         ),
// //                       ),
    
// //                       SizedBox(width: 6),
// //                       Text(
// //                         "• ${item["time"]}",
// //                         style: TextStyle(
// //                           color: kWhiteColor.withOpacity(.7),
// //                           fontSize: 12,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   SizedBox(height: 6),
// //                   Text(
// //                     item["title"]!,
// //                     style: TextStyle(
// //                       color: kWhiteColor,
// //                       fontSize: 17,
// //                       height: 1.2,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }



// //    // !🔵 Builds page indicator (small blue & gray dots)
// //   Widget _buildIndicator() {
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.center,
// //       children: List.generate(
// //         newsItems.length,
// //         (index) => AnimatedContainer(
// //           duration: const Duration(milliseconds: 300),
// //           margin: const EdgeInsets.symmetric(horizontal: 4),

// //           // !🔸 Reduced active width for a cleaner look (was 22 → now 16)
// //           width: _currentPage == index ? 16 : 8,
// //           height: 8,

// //           //! indicator colors & shape
// //           decoration: BoxDecoration(
// //             color: _currentPage == index ? Colors.blueAccent : Colors.grey[400],
// //             borderRadius: BorderRadius.circular(12),
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// // }





