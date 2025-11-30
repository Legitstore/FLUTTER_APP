import 'package:cnn_news_app/models/news_data.dart';
import 'package:cnn_news_app/models/news_models.dart';
import 'package:cnn_news_app/screens/bookmark/providers/bookmark_provider.dart';
import 'package:cnn_news_app/screens/detail/detail_view_screen.dart';
import 'package:cnn_news_app/screens/home/components/news_tile.dart';
import 'package:cnn_news_app/screens/home/widgets/category_filter.dart';
import 'package:cnn_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Body extends StatefulWidget {
  final NewsModel news;
  const Body({super.key, required this.news});

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: [
        Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: kPadding15,
                vertical: kPadding15,
              ),
              child: Column(
                children: [
                  //? REUSABLE HEADER
                  Row(
                    // crossAxisAlignment: CrossAxisAlignment.s,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Breaking News",
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: kBlackColor,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          Text(
                            "Monday, 24 November",
                            style: TextStyle(
                              color: kBlackColor.withOpacity(.7),
                              fontSize: 12,
                            ),
                          ),
                        ],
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
                ],
              ),
            ),

            SizedBox(height: 2),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: kPadding15,
                      ),

                      // ? BREAKING NEWS LIST
                      child: Stack(
                        children: [
                          Container(
                            height: 200,
                            decoration: BoxDecoration(
                              color: kOffWhiteColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                "https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=600",
                                fit: BoxFit.cover,
                                height: 200,
                                width: size.width,
                              ),
                            ),
                          ),

                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    kBlackColor.withOpacity(.2),
                                    kBlackColor.withOpacity(.5),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            bottom: 13,
                            left: 13,
                            right: 13,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 15,
                                      backgroundImage: NetworkImage(
                                        "https://images.unsplash.com/photo-1584359983106-ef9366f27454?w=600",
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "CNN Indonesia",
                                      style: TextStyle(
                                        color: kWhiteColor.withOpacity(.7),
                                        fontSize: 14,
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "•",
                                      style: TextStyle(
                                        color: kWhiteColor.withOpacity(.7),
                                        fontSize: 14,
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "12h",
                                      style: TextStyle(
                                        color: kWhiteColor.withOpacity(.7),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 6),

                                Text(
                                  "Turkey earthquake: Survivors in streets as rain hampers rescue",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    color: kWhiteColor,
                                  ),
                                ),

                                // SizedBox(height: 2),
                                Text(
                                  "Heavy rain made the task of searching for survivors difficult",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: kWhiteColor.withOpacity(.7),
                                    // fontWeight: FontWeight.w500
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 6),

                    // ? CATEGORY LIST
                    CategoryFilter(),

                    SizedBox(height: 6),

                    // ? LIST OF NEWS
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: kPadding15,
                      ),

                      child: ListView.builder(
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
                    ),
                  ],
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
      ],
    );
  }
}
