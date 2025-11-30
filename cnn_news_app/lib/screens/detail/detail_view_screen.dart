//

import 'package:cnn_news_app/models/news_models.dart';
import 'package:cnn_news_app/screens/bookmark/providers/bookmark_provider.dart';
import 'package:cnn_news_app/screens/detail/full_screen_image.dart';
import 'package:cnn_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

class DetailViewScreen extends StatefulWidget {
  final NewsModel news;

  const DetailViewScreen({super.key, required this.news});

  @override
  State<DetailViewScreen> createState() => _DetailViewScreenState();
}

class _DetailViewScreenState extends State<DetailViewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // HEADER
                Padding(
                  padding: EdgeInsets.all(kPadding15),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CircleAvatar(
                            radius: 15,
                            backgroundColor: kOffWhiteColor,
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              hoverColor: Colors.black12,
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: Icon(
                                MdiIcons.chevronLeft,
                                size: 20,
                                color: kBlackColor,
                              ),
                            ),
                          ),

                          Row(
                            children: [
                              // CircleAvatar(
                              //   radius: 15,
                              //   backgroundColor: kOffWhiteColor,
                              //   child: IconButton(
                              //     padding: EdgeInsets.zero,
                              //     hoverColor: Colors.black12,
                              //     onPressed: () {

                              //     },
                              //     icon: Icon(
                              //       PhosphorIconsRegular.bookmarkSimple,
                              //       size: 20,
                              //       color: Colors.grey,
                              //     ),
                              //   ),
                              // ),
                              CircleAvatar(
                                radius: 15,
                                backgroundColor: kOffWhiteColor,
                                child: Consumer<BookmarkProvider>(
                                  builder: (context, provider, _) {
                                    bool saved = provider.isBookmarked(
                                      widget.news.id,
                                    );

                                    return IconButton(
                                      padding: EdgeInsets.zero,
                                      onPressed: () {
                                        provider.toggleBookmark(widget.news);
                                      },
                                      icon: Icon(
                                        saved
                                            ? PhosphorIconsFill.bookmarkSimple
                                            : PhosphorIconsRegular
                                                  .bookmarkSimple,
                                        size: 20,
                                        color: saved ? kBlueColor : kGreyColor,
                                      ),
                                    );
                                  },
                                ),
                              ),

                              SizedBox(width: 10),

                              CircleAvatar(
                                radius: 15,
                                backgroundColor: kOffWhiteColor,
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  hoverColor: Colors.black12,
                                  onPressed: () {},
                                  icon: Icon(
                                    MdiIcons.dotsHorizontal,
                                    size: 20,
                                    color: kBlackColor.withOpacity(.5),
                                  ),
                                ),
                              ),
                            ],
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
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 15,
                                backgroundImage: NetworkImage(
                                  // "https://upload.wikimedia.org/wikipedia/commons/thumb/9/91/CNN_Indonesia_logo.svg/640px-CNN_Indonesia_logo.svg.png",
                                  widget.news.authorImage,
                                ),
                              ),

                              SizedBox(width: 6),

                              Text(
                                // "CNN Indonesia",
                                widget.news.author,
                                style: TextStyle(
                                  color: kBlackColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 8),

                          Text(
                            // "NASA astronauts voice confidence that Boeing Starliner will bring them home",
                            widget.news.title,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: kBlackColor,
                              height: 1.1,
                            ),
                          ),

                          SizedBox(height: 20),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                // "Joey Roulette",
                                widget.news.publisherName,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: kBlackColor,
                                ),
                              ),
                              Text(
                                "${widget.news.timeAgo} Thu, November 27, 2025 at 2:43 AM",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: kBlackColor.withOpacity(.5),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 20),

                          // Container(
                          //   height: 200,
                          //   decoration: BoxDecoration(
                          //     color: kOffWhiteColor,
                          //     borderRadius: BorderRadius.circular(12),
                          //   ),
                          //   child: ClipRRect(
                          //     borderRadius: BorderRadius.circular(12),
                          //     child: Image.network(
                          //       widget.news.newsImage,
                          //       height: 200,
                          //       width: double.infinity,
                          //       fit: BoxFit.cover,
                          //     ),
                          //   ),
                          // ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  opaque:
                                      false, // Makes the background transparent
                                  pageBuilder: (context, _, __) =>
                                      FullScreenImage(
                                        imageUrl: widget.news.newsImage,
                                      ),
                                ),
                              );
                            },
                            child: Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: kOffWhiteColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Hero(
                                  tag: widget.news.newsImage,
                                  child: Image.network(
                                    widget.news.newsImage,
                                    height: 200,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 10),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    PhosphorIconsRegular.clock,
                                    size: 14,
                                    color: kBlackColor.withOpacity(.7),
                                  ),
                                  SizedBox(width: 3),
                                  Text(
                                    // "${widget.news.readingTime} read",
                                    "${widget.news.estimatedReadingTime} read",
                                    style: TextStyle(
                                      color: kBlackColor.withOpacity(.7),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),

                              Row(
                                children: [
                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: () {},
                                        child: Icon(
                                          PhosphorIconsRegular.fire,
                                          size: 16,
                                          color: kBlackColor.withOpacity(.7),
                                        ),
                                      ),
                                      Text(
                                        "12h",
                                        style: TextStyle(
                                          color: kBlackColor.withOpacity(.7),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(width: 12),

                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: () {},
                                        child: Icon(
                                          PhosphorIconsRegular.telegramLogo,
                                          size: 16,
                                          color: kBlackColor.withOpacity(.7),
                                        ),
                                      ),
                                      Text(
                                        "12h",
                                        style: TextStyle(
                                          color: kBlackColor.withOpacity(.7),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),

                          SizedBox(height: 10),

                          Column(
                            children: [
                              Text(
                                widget.news.title,
                                style: TextStyle(
                                  color: kBlackColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              SizedBox(height: 10),

                              for (String paragraph in widget.news.paragraphs)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 5),
                                  child: Text(
                                    paragraph,
                                    textAlign: TextAlign.justify,
                                    style: TextStyle(
                                      color: kBlackColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // FIXED BOTTOM "READ LATER" BANNER
            Consumer<BookmarkProvider>(
              builder: (context, provider, _) {
                bool saved = provider.isBookmarked(widget.news.id);

                // if (!saved) return SizedBox();
                if (!provider.showBanner || !saved) return SizedBox();
                return Positioned(
                  bottom: 50,
                  left: kPadding15,
                  right: kPadding15,
                  child: AnimatedOpacity(
                    // opacity: saved ? 1.0 : 0.0,
                    opacity: provider.showBanner ? 1.0 : 0.0,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,

                    child: IgnorePointer(
                      //  ignoring: !saved, // Prevent interaction when invisible
                      ignoring: !provider.showBanner,
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: kBlackColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                "Added to Read Later",
                                style: TextStyle(color: kWhiteColor),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(right: 12),
                              child: Icon(Icons.bookmark, color: kWhiteColor),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            // Positioned(
            //   bottom: 50,
            //   left: kPadding15,
            //   right: kPadding15,
            //   child: Container(
            //     height: 50,
            //     decoration: BoxDecoration(
            //       color: kBlackColor,
            //       borderRadius: BorderRadius.circular(6),
            //     ),
            //     child: Padding(
            //       padding: const EdgeInsets.symmetric(horizontal: kPadding10),
            //       child: Row(
            //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //         children: [
            //           Text(
            //             "Added to Read Later",
            //             style: TextStyle(color: kWhiteColor),
            //           ),
            //           Icon(MdiIcons.bookmark, color: kWhiteColor, size: 20),
            //         ],
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}







// class DetailViewScreen extends StatefulWidget {
//   final NewsModel news;

//   const DetailViewScreen({super.key, required this.news});

//   @override
//   State<DetailViewScreen> createState() => _DetailViewScreenState();
// }

// class _DetailViewScreenState extends State<DetailViewScreen> {
//   // bool isBookmarked = false;
//   // bool showBanner = false;

//   // @override
//   // void initState() {
//   //   super.initState();
//   //   _checkBookmarkStatus();
//   // }

//   // void _checkBookmarkStatus() async {
//   //   bool bookmarked = await BookmarkService.isBookmarked(widget.news.id);
//   //   setState(() {
//   //     isBookmarked = bookmarked;
//   //   });
//   // }

//   // void _toggleBookmark() async {
//   //   if (isBookmarked) {
//   //     await BookmarkService.removeBookmark(widget.news.id);
//   //   } else {
//   //     await BookmarkService.addBookmark(widget.news.id);

//   //     setState(() {
//   //       showBanner = true;
//   //     });

//   //     // Auto hide banner after 2 seconds
//   //     Future.delayed(Duration(seconds: 2), () {
//   //       if (mounted) {
//   //         setState(() {
//   //           showBanner = false;
//   //         });
//   //       }
//   //     });
//   //   }

//   //   setState(() {
//   //     isBookmarked = !isBookmarked;
//   //   });
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: kWhiteColor,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             Column(
//               children: [
//                 // HEADER
//                 Padding(
//                   padding: EdgeInsets.all(kPadding15),
//                   child: Column(
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           CircleAvatar(
//                             radius: 15,
//                             backgroundColor: kOffWhiteColor,
//                             child: IconButton(
//                               padding: EdgeInsets.zero,
//                               hoverColor: Colors.black12,
//                               onPressed: () {
//                                 Navigator.pop(context);
//                               },
//                               icon: Icon(
//                                 MdiIcons.chevronLeft,
//                                 size: 20,
//                                 color: kBlackColor,
//                               ),
//                             ),
//                           ),

//                           Row(
//                             children: [
//                               CircleAvatar(
//                                 radius: 15,
//                                 backgroundColor: kOffWhiteColor,
//                                 child: IconButton(
//                                   padding: EdgeInsets.zero,
//                                   hoverColor: Colors.black12,
//                                   onPressed: () {

//                                   },
//                                   // onPressed: _toggleBookmark,
//                                   icon: Icon(
//                                     MdiIcons.bookmark,
//                                     size: 20,
//                                     color: kBlueColor,
//                                     // color: isBookmarked
//                                     //     ? kBlueColor
//                                     //     : kBlackColor.withOpacity(.5),
//                                   ),
//                                 ),
//                               ),

//                               SizedBox(width: 10),

//                               CircleAvatar(
//                                 radius: 15,
//                                 backgroundColor: kOffWhiteColor,
//                                 child: IconButton(
//                                   padding: EdgeInsets.zero,
//                                   hoverColor: Colors.black12,
//                                   onPressed: () {},
//                                   icon: Icon(
//                                     MdiIcons.dotsHorizontal,
//                                     size: 20,
//                                     color: kBlackColor.withOpacity(.5),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),

//                 SizedBox(height: 10),

//                 // MAIN DETAILS SCROLL AREA
//                 Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.only(
//                       left: kPadding15,
//                       right: kPadding15,
//                     ),
//                     child: SingleChildScrollView(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               CircleAvatar(
//                                 radius: 15,
//                                 backgroundImage: NetworkImage(
//                                   // "https://upload.wikimedia.org/wikipedia/commons/thumb/9/91/CNN_Indonesia_logo.svg/640px-CNN_Indonesia_logo.svg.png",
//                                   widget.news.authorImage,
//                                 ),
//                               ),

//                               SizedBox(width: 6),

//                               Text(
//                                 // "CNN Indonesia",
//                                 widget.news.author,
//                                 style: TextStyle(
//                                   color: kBlackColor,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ],
//                           ),

//                           SizedBox(height: 8),

//                           Text(
//                             // "NASA astronauts voice confidence that Boeing Starliner will bring them home",
//                             widget.news.title,
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 20,
//                               color: kBlackColor,
//                               height: 1.1,
//                             ),
//                           ),

//                           SizedBox(height: 20),

//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 // "Joey Roulette",
//                                 widget.news.publisherName!,
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                   color: kBlackColor,
//                                 ),
//                               ),
//                               Text(
//                                 "${widget.news.timeAgo} Thu, November 27, 2025 at 2:43 AM",
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: kBlackColor.withOpacity(.5),
//                                 ),
//                               ),
//                             ],
//                           ),

//                           SizedBox(height: 20),

//                           Container(
//                             height: 200,
//                             decoration: BoxDecoration(
//                               color: kOffWhiteColor,
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(12),
//                               child: Image.network(
//                                 widget.news.newsImage,
//                                 height: 200,
//                                 width: double.infinity,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),

//                           SizedBox(height: 10),

//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Row(
//                                 children: [
//                                   Icon(
//                                     PhosphorIconsRegular.clock,
//                                     size: 14,
//                                     color: kBlackColor.withOpacity(.7),
//                                   ),
//                                   SizedBox(width: 3),
//                                   Text(
//                                     "${widget.news.readingTime} read",
//                                     style: TextStyle(
//                                       color: kBlackColor.withOpacity(.7),
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                 ],
//                               ),

//                               Row(
//                                 children: [
//                                   Row(
//                                     children: [
//                                       InkWell(
//                                         onTap: () {},
//                                         child: Icon(
//                                           PhosphorIconsRegular.fire,
//                                           size: 16,
//                                           color: kBlackColor.withOpacity(.7),
//                                         ),
//                                       ),
//                                       Text(
//                                         "12h",
//                                         style: TextStyle(
//                                           color: kBlackColor.withOpacity(.7),
//                                           fontSize: 12,
//                                         ),
//                                       ),
//                                     ],
//                                   ),

//                                   SizedBox(width: 12),

//                                   Row(
//                                     children: [
//                                       InkWell(
//                                         onTap: () {},
//                                         child: Icon(
//                                           PhosphorIconsRegular.telegramLogo,
//                                           size: 16,
//                                           color: kBlackColor.withOpacity(.7),
//                                         ),
//                                       ),
//                                       Text(
//                                         "12h",
//                                         style: TextStyle(
//                                           color: kBlackColor.withOpacity(.7),
//                                           fontSize: 12,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),

//                           SizedBox(height: 10),

//                           Column(
//                             children: [
//                               Text(
//                                 widget.news.title,
//                                 style: TextStyle(
//                                   color: kBlackColor,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),

//                               SizedBox(height: 10),

//                               for (String paragraph in widget.news.paragraphs)
//                                 Padding(
//                                   padding: const EdgeInsets.only(bottom: 5),
//                                   child: Text(
//                                     paragraph,
//                                     style: TextStyle(
//                                       color: kBlackColor,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                 ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),

//                 // SizedBox(height: 60),
//               ],
//             ),

//             // FIXED BOTTOM "READ LATER" BANNER
//             // if (showBanner)
//             //   Positioned(
//             //     bottom: 50,
//             //     left: kPadding15,
//             //     right: kPadding15,
//             //     child: AnimatedOpacity(
//             //       opacity: showBanner ? 1.0 : 0.0,
//             //       duration: Duration(milliseconds: 300),
//             //       child: Container(
//             //         height: 50,
//             //         decoration: BoxDecoration(
//             //           color: kBlackColor,
//             //           borderRadius: BorderRadius.circular(6),
//             //         ),
//             //         child: Padding(
//             //           padding: const EdgeInsets.symmetric(
//             //             horizontal: kPadding10,
//             //           ),
//             //           child: Row(
//             //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             //             children: [
//             //               Text(
//             //                 "Added to Read Later",
//             //                 style: TextStyle(color: kWhiteColor),
//             //               ),
//             //               Icon(MdiIcons.bookmark, color: kWhiteColor, size: 20),
//             //             ],
//             //           ),
//             //         ),
//             //       ),
//             //     ),
//             //   ),




//             Positioned(
//               bottom: 50,
//               left: kPadding15,
//               right: kPadding15,
//               child: Container(
//                 height: 50,
//                 decoration: BoxDecoration(
//                   color: kBlackColor,
//                   borderRadius: BorderRadius.circular(6),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: kPadding10),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "Added to Read Later",
//                         style: TextStyle(color: kWhiteColor),
//                       ),
//                       Icon(MdiIcons.bookmark, color: kWhiteColor, size: 20),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
