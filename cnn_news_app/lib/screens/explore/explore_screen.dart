import 'package:cnn_news_app/models/news_data.dart';
import 'package:cnn_news_app/screens/detail/detail_view_screen.dart';
import 'package:cnn_news_app/screens/home/components/news_tile.dart';
import 'package:cnn_news_app/widgets/publishers_filter.dart';
import 'package:cnn_news_app/screens/home/widgets/category_filter.dart';
import 'package:cnn_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: kWhiteColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: kPadding15,
                right: kPadding15,
                top: kPadding15,
              ),
              child: Column(
                children: [
                  // ? SEARCH BAR
                  Row(
                    children: [
                      
                      Expanded(
                        child: Container(
                          height: 45,
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(
                            horizontal: kPadding15,
                            // vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: kOffWhiteColor,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: TextField(
                            style: TextStyle(color: kBlackColor, fontSize: 18),
                            decoration: InputDecoration(
                              hintText: 'Search',
                              prefixIcon: Icon(
                                PhosphorIconsRegular.magnifyingGlass,
                                color: kGreyColor,
                                // color: kBlackColor.withOpacity(.5),
                                size: 25,
                              ),
                              prefixIconConstraints: BoxConstraints(
                                minWidth: 10,
                              ),
                              hintStyle: TextStyle(
                                color: kBlackColor.withOpacity(.5),
                                fontSize: 16,
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
        
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Cancel",
                          style: TextStyle(
                            color: kGreyColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        
            SizedBox(height: 6),
        
            // ? CATEGORY LIST
            CategoryFilter(),
        
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: kPadding15),
        
                      // ? REUSABLE HEADER
                      child: Row(
                        // crossAxisAlignment: CrossAxisAlignment.s,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Trendy News",
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: kBlackColor,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
        
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "See all",
                              style: TextStyle(
                                color: kBlueColor,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
        
                    SizedBox(height: 4),
        
                    // ? TRENDY NEWS LIST
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(
                        horizontal: kPadding15,
                        vertical: kPadding10 / 2,
                      ),
                      child: Row(
                        children: [
                          Container(
                            margin: EdgeInsets.only(right: kPadding10),
                            width: 260,
                            decoration: BoxDecoration(
                              color: kWhiteColor,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(0, 1),
                                  blurRadius: 55,
                                  color: kBlackColor.withOpacity(.1),
                                ),
                              ],
                            ),
        
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    topRight: Radius.circular(12),
                                  ),
                                  child: SizedBox(
                                    height: 120,
                                    width: size.width,
                                    // width: double.infinity,
                                    child: Image.network(
                                      "https://media.istockphoto.com/id/2193790403/photo/businessman-going-to-work-on-electric-scooter.webp?a=1&b=1&s=612x612&w=0&k=20&c=bTiARTncg846k0CnEHdeOZKz6Omi-Z1SIJVqkofYtG8=",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
        
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: kPadding10,
                                    right: kPadding10,
                                    top: kPadding10,
                                    bottom: kPadding10 / 2,
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Sharon Stone Says She Lost 18 Million of Her Savings After Suffering a Stroke in 2001",
                                        style: TextStyle(
                                          color: kBlackColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11.5,
                                        ),
                                      ),
        
                                      SizedBox(height: 10),
        
                                      // ? NEWS COMMENT AND LIKES SECTION
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "5 articles • 4,286 reads",
                                                style: TextStyle(
                                                  color: kBlackColor
                                                      .withOpacity(.7),
                                                  fontSize: 10.5,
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
                                                      color: kBlackColor
                                                          .withOpacity(.7),
                                                    ),
                                                  ),
        
                                                  Text(
                                                    "12h",
                                                    style: TextStyle(
                                                      color: kBlackColor
                                                          .withOpacity(.7),
                                                      fontSize: 10.5,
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
                                                      MdiIcons.bookmark,
                                                      size: 16,
                                                      color: kBlueColor,
                                                    ),
                                                  ),
        
                                                  Text(
                                                    "12h",
                                                    style: TextStyle(
                                                      color: kBlackColor
                                                          .withOpacity(.7),
                                                      fontSize: 10.5,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
        
                          Container(
                            margin: EdgeInsets.only(right: kPadding10),
                            width: 260,
                            decoration: BoxDecoration(
                              color: kWhiteColor,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(0, 1),
                                  blurRadius: 55,
                                  color: kBlackColor.withOpacity(.1),
                                ),
                              ],
                            ),
        
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    topRight: Radius.circular(12),
                                  ),
                                  child: SizedBox(
                                    height: 120,
                                    width: size.width,
                                    // width: double.infinity,
                                    child: Image.network(
                                      "https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=600",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
        
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: kPadding10,
                                    right: kPadding10,
                                    top: kPadding10,
                                    bottom: kPadding10 / 2,
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Sharon Stone Says She Lost 18 Million of Her Savings After Suffering a Stroke in 2001",
                                        style: TextStyle(
                                          color: kBlackColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11.5,
                                        ),
                                      ),
        
                                      SizedBox(height: 10),
        
                                      // ? NEWS COMMENT AND LIKES SECTION
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "5 articles • 4,286 reads",
                                                style: TextStyle(
                                                  color: kBlackColor
                                                      .withOpacity(.7),
                                                  fontSize: 10.5,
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
                                                      color: kBlackColor
                                                          .withOpacity(.7),
                                                    ),
                                                  ),
        
                                                  Text(
                                                    "12h",
                                                    style: TextStyle(
                                                      color: kBlackColor
                                                          .withOpacity(.7),
                                                      fontSize: 10.5,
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
                                                      MdiIcons.bookmark,
                                                      size: 16,
                                                      color: kBlueColor,
                                                    ),
                                                  ),
        
                                                  Text(
                                                    "12h",
                                                    style: TextStyle(
                                                      color: kBlackColor
                                                          .withOpacity(.7),
                                                      fontSize: 10.5,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
        
                    SizedBox(height: 4),
        
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: kPadding15),
        
                      child: Column(
                        children: [
                          // ? REUSABLE HEADER
                          Row(
                            // crossAxisAlignment: CrossAxisAlignment.s,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Publishers",
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: kBlackColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
        
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  "See all",
                                  style: TextStyle(
                                    color: kBlueColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
        
                          SizedBox(height: 6),
        
                          // ? PUBLISHERS LIST
                          PublishersFilter(),
        
                          SizedBox(height: 8),
        
                          // ? REUSABLE HEADER
                          Row(
                            // crossAxisAlignment: CrossAxisAlignment.s,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Top news",
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: kBlackColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                              ),
        
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  "See all",
                                  style: TextStyle(
                                    color: kBlueColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
        
                          SizedBox(height: 6),

                          ListView.builder(
                            shrinkWrap: true,
                            itemCount: demoNews.length,

                            itemBuilder: (context, index) {
                              final news = demoNews[index];

                              return NewsTile(
                                news: news,
                                press: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        DetailViewScreen(news: news),
                                  ),
                                ),
                              );
                            },
                          ),
        
                          // ListView(
                          //   shrinkWrap: true,
                          //   children: [
                          //     Container(
                          //       margin: EdgeInsets.only(bottom: kPadding15),
                          //       padding: EdgeInsets.only(bottom: kPadding10),
                          //       width: size.width,
                          //       decoration: BoxDecoration(
                          //         border: Border(
                          //           bottom: BorderSide(
                          //             color: kBlackColor.withOpacity(.2),
                          //           ),
                          //         ),
                          //       ),
                          //       child: Column(
                          //         crossAxisAlignment: CrossAxisAlignment.start,
                          //         children: [
                          //           Row(
                          //             crossAxisAlignment:
                          //                 CrossAxisAlignment.start,
                          //             mainAxisAlignment:
                          //                 MainAxisAlignment.spaceBetween,
                          //             children: [
                          //               Expanded(
                          //                 child: Column(
                          //                   children: [
                          //                     // ? NEWS AUTHOR AND IMG
                          //                     Row(
                          //                       children: [
                          //                         // ? NEWS PROFILE IMG
                          //                         CircleAvatar(
                          //                           radius: 15,
                          //                           backgroundImage: NetworkImage(
                          //                             "https://upload.wikimedia.org/wikipedia/commons/thumb/9/91/CNN_Indonesia_logo.svg/640px-CNN_Indonesia_logo.svg.png",
                          //                           ),
                          //                         ),
                          //                         SizedBox(width: 5),
        
                          //                         // ? NEWS AUTHOR
                          //                         Text(
                          //                           "CNN Indonesia",
                          //                           style: TextStyle(
                          //                             color: kBlackColor,
                          //                             fontSize: 14,
                          //                           ),
                          //                         ),
                          //                         SizedBox(width: 5),
                          //                         Text(
                          //                           "•",
                          //                           style: TextStyle(
                          //                             color: kBlackColor,
                          //                             fontSize: 14,
                          //                           ),
                          //                         ),
                          //                         SizedBox(width: 5),
        
                          //                         // ? NEWS TIME
                          //                         Text(
                          //                           "12h",
                          //                           style: TextStyle(
                          //                             color: kBlackColor,
                          //                             fontSize: 14,
                          //                           ),
                          //                         ),
                          //                       ],
                          //                     ),
        
                          //                     SizedBox(height: 5),
        
                          //                     // ? NEWS TITLE
                          //                     Text(
                          //                       "NASA astronauts voice confidence that Boeing Starliner will bring them home",
                          //                       maxLines: 3,
                          //                       overflow: TextOverflow.ellipsis,
                          //                       style: TextStyle(
                          //                         color: kBlackColor,
                          //                         fontWeight: FontWeight.bold,
                          //                         fontSize: 14,
                          //                       ),
                          //                     ),
                          //                   ],
                          //                 ),
                          //               ),
        
                          //               SizedBox(width: 5),
        
                          //               // ? NEWS IMAGE
                          //               ClipRRect(
                          //                 borderRadius: BorderRadius.circular(
                          //                   12,
                          //                 ),
                          //                 child: SizedBox(
                          //                   height: 100,
                          //                   width: 100,
                          //                   child: Image.network(
                          //                     "https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=600",
                          //                     fit: BoxFit.cover,
                          //                     // width: size.width,
                          //                   ),
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
        
                          //           SizedBox(height: 7),
        
                          //           // ? NEWS LITTLE BODY DISPLAYED
                          //           Container(
                          //             padding: EdgeInsets.only(
                          //               left: kPadding10,
                          //             ),
                          //             decoration: BoxDecoration(
                          //               border: Border(
                          //                 left: BorderSide(
                          //                   color: kBlueColor.withOpacity(.5),
                          //                   width: 2.0,
                          //                 ),
                          //               ),
                          //             ),
                          //             child: Text(
                          //               "WASHINGTON (rEUTERS) - The first two astronauts to fly aboard Boeing's Starliner spacecraft spoke publicly on Wednesday from their temporary home aboard the internation Space Station (ISS)",
                          //               style: TextStyle(
                          //                 color: Colors.grey.shade500,
                          //                 fontSize: 11,
                          //                 fontWeight: FontWeight.w600,
                          //               ),
                          //             ),
                          //           ),
        
                          //           SizedBox(height: 10),
        
                          //           // ? NEWS COMMENT AND LIKES SECTION
                          //           Row(
                          //             mainAxisAlignment:
                          //                 MainAxisAlignment.spaceBetween,
                          //             children: [
                          //               Row(
                          //                 children: [
                          //                   Icon(
                          //                     PhosphorIconsRegular.clock,
                          //                     size: 14,
                          //                     color: kBlackColor.withOpacity(
                          //                       .7,
                          //                     ),
                          //                   ),
        
                          //                   SizedBox(width: 3),
                          //                   Text(
                          //                     "4 min read",
                          //                     style: TextStyle(
                          //                       color: kBlackColor.withOpacity(
                          //                         .7,
                          //                       ),
                          //                       fontSize: 12,
                          //                     ),
                          //                   ),
                          //                 ],
                          //               ),
        
                          //               Row(
                          //                 children: [
                          //                   Row(
                          //                     children: [
                          //                       InkWell(
                          //                         onTap: () {},
                          //                         child: Icon(
                          //                           FontAwesomeIcons.fire,
                          //                           size: 14,
                          //                           color: Colors.red,
                          //                         ),
                          //                       ),
        
                          //                       Text(
                          //                         "12h",
                          //                         style: TextStyle(
                          //                           color: kBlackColor
                          //                               .withOpacity(.7),
                          //                           fontSize: 12,
                          //                         ),
                          //                       ),
                          //                     ],
                          //                   ),
        
                          //                   SizedBox(width: 12),
        
                          //                   Row(
                          //                     children: [
                          //                       InkWell(
                          //                         onTap: () {},
                          //                         child: Icon(
                          //                           MdiIcons.bookmark,
                          //                           size: 16,
                          //                           color: kBlueColor,
                          //                         ),
                          //                       ),
        
                          //                       Text(
                          //                         "12h",
                          //                         style: TextStyle(
                          //                           color: kBlackColor
                          //                               .withOpacity(.7),
                          //                           fontSize: 12,
                          //                         ),
                          //                       ),
                          //                     ],
                          //                   ),
                          //                   SizedBox(width: 12),
        
                          //                   Row(
                          //                     children: [
                          //                       InkWell(
                          //                         onTap: () {},
                          //                         child: Icon(
                          //                           PhosphorIconsRegular
                          //                               .telegramLogo,
                          //                           size: 16,
                          //                           color: kBlackColor
                          //                               .withOpacity(.7),
                          //                         ),
                          //                       ),
        
                          //                       Text(
                          //                         "12h",
                          //                         style: TextStyle(
                          //                           color: kBlackColor
                          //                               .withOpacity(.7),
                          //                           fontSize: 12,
                          //                         ),
                          //                       ),
                          //                     ],
                          //                   ),
                          //                 ],
                          //               ),
                          //             ],
                          //           ),
                          //         ],
                          //       ),
                          //     ),
        
                          //   ],
                          // ),
                        ],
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
