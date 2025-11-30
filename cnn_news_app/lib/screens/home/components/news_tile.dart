import 'package:cnn_news_app/models/news_models.dart';
import 'package:cnn_news_app/screens/bookmark/providers/bookmark_provider.dart';
import 'package:cnn_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

class NewsTile extends StatelessWidget {
  const NewsTile({
    super.key, 
    required this.news, 
    required this.press, 
    this.showSubTitle = true, // <-- new optional flag
  });

  final NewsModel news;
  final VoidCallback press;
  final bool showSubTitle;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: press,
      child: Container(
        margin: EdgeInsets.only(bottom: kPadding15),
        padding: EdgeInsets.only(bottom: kPadding10),
        width: size.width,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: kBlackColor.withOpacity(.2)),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      // ? NEWS AUTHOR AND IMG
                      Row(
                        children: [
                          // ? NEWS PROFILE IMG
                          CircleAvatar(
                            radius: 15,
                            backgroundImage: NetworkImage(news.authorImage),
                          ),
                          SizedBox(width: 5),

                          // ? NEWS AUTHOR
                          Text(
                            // "CNN Indonesia",
                            news.author,
                            style: TextStyle(color: kBlackColor, fontSize: 14),
                          ),
                          SizedBox(width: 5),
                          Text(
                            "•",
                            style: TextStyle(color: kBlackColor, fontSize: 14),
                          ),
                          SizedBox(width: 5),

                          // ? NEWS TIME
                          Text(
                            // "12h",
                            news.timeAgo,
                            style: TextStyle(color: kBlackColor, fontSize: 14),
                          ),
                        ],
                      ),

                      SizedBox(height: 5),

                      // ? NEWS TITLE
                      Text(
                        // "NASA astronauts voice confidence that Boeing Starliner will bring them home",
                        news.title,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: kBlackColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 5),

                // ? NEWS IMAGE
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    height: 100,
                    width: 100,
                    child: Image.network(
                      // "https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=600",
                      news.newsImage,
                      fit: BoxFit.cover,
                      // width: size.width,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 7),

            // ? NEWS LITTLE BODY DISPLAYED
            if (showSubTitle)
              Container(
              padding: EdgeInsets.only(left: kPadding10),
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(
                    color: kBlueColor.withOpacity(.5),
                    width: 2.0,
                  ),
                ),
              ),
              child: Text(
                // "WASHINGTON (rEUTERS) - The first two astronauts to fly aboard Boeing's Starliner spacecraft spoke publicly on Wednesday from their temporary home aboard the internation Space Station (ISS)",
                news.subTitle,
                textAlign: TextAlign.justify,
                style: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            SizedBox(height: 10),

            // ? NEWS COMMENT AND LIKES SECTION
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
                      "${news.estimatedReadingTime} read",
                      // "${news.readingTime} read",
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
                            FontAwesomeIcons.fire,
                            size: 14,
                            color: Colors.red,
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
                        //  InkWell(
                        //   onTap: () {},
                        //   child: Icon(
                        //     MdiIcons.bookmark,
                        //     size: 16,
                        //     color: kBlueColor,
                        //   ),
                        // ),
                        Consumer<BookmarkProvider>(
                          builder: (context, provider, _) {
                            bool saved = provider.isBookmarked(news.id);

                            return InkWell(
                              onTap: () => provider.toggleBookmark(news),
                              child: Icon(
                                saved
                                    ? MdiIcons.bookmark
                                    : MdiIcons.bookmarkOutline,
                                size: 16,
                                color: saved ? kBlueColor : kGreyColor,
                              ),
                            );
                          },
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
          ],
        ),
      ),
    );
  }
}
