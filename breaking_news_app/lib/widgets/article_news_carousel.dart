import 'package:breaking_news_app/screens/home/components/details_page.dart';
import 'package:breaking_news_app/screens/home/models/news_data.dart';
import 'package:breaking_news_app/screens/home/models/news_model.dart';
import 'package:breaking_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class ArticleNewsCarousel extends StatefulWidget {
  const ArticleNewsCarousel({super.key});

  @override
  _ArticleNewsCarouselState createState() => _ArticleNewsCarouselState();
}

class _ArticleNewsCarouselState extends State<ArticleNewsCarousel> {
  // Page controller to manage scrolling behavior between pages
  final PageController _controller = PageController(
    viewportFraction: 0.86,
    // initialPage: 2,
  );

  //* Tracks the current visible page index for indicator updates
  int _currentPage = 0;

  @override

  Widget build(BuildContext context) {
    return Column(
      children: [
        // 🔹 Main carousel area
        SizedBox(
          height: 180, // total height of carousel section
          child: PageView.builder(
            controller: _controller,
            // itemCount: newsItems.length,
            itemCount: breakingNews.length,
            //? update current page index when user scrolls
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  // default scale value
                  double value = 1.0;

                  //   //! 🔸 scale difference softened (1.0 vs 0.95)
                  //   //! makes side cards slightly smaller but still visible
                  if (_controller.hasClients &&
                      _controller.position.haveDimensions) {
                    value = (_controller.page! - index).abs();
                    value = (1 - (value * 0.09)).clamp(0.43, 1.0);
                  } else {
                    // first frame fallback → proper spacing before scroll
                    value = (index == 0) ? 1.0 : 0.91;
                  }

                  //! scale animation effect for center card
                  return Center(
                    child: SizedBox(
                      height: Curves.easeOut.transform(value) * 220,
                      child: Transform.scale(scale: value, child: child),
                    ),
                  );
                },
                //! build each card (image, text, overlay, etc.)
                // child: _buildNewsCard(newsItems[index]),
                
                child: _buildNewsCard(index),
              );
            },
          ),
        ),

        const SizedBox(height: 12),

        //! 🔹 Page indicator (dots below carousel)
        _buildIndicator(),
      ],
    );
  }




  // !🧱 Builds one card widget (image, gradient overlay, texts)
  Widget _buildNewsCard(int index) {
    final NewsModel news = breakingNews[index];

    return BreakingNewsTile(
      
      news: news,
      press: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => 
        DetailsPage(news: news)));
      },
      
    );

 
  }


  // !🔵 Builds page indicator (small blue & gray dots)
  Widget _buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        breakingNews.length,
        // newsItems.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),

          // !🔸 Reduced active width for a cleaner look (was 22 → now 16)
          width: _currentPage == index ? 16 : 8,
          height: 8,

          //! indicator colors & shape
          decoration: BoxDecoration(
            color: _currentPage == index ? Colors.blueAccent : Colors.grey[400],
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}




class BreakingNewsTile extends StatelessWidget {
  final NewsModel news;
  

  final VoidCallback press;

  const BreakingNewsTile({
    super.key, required this.news, required this.press,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: kBlackColor.withOpacity(.12),
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              Positioned.fill(
                child: Container(
                  height: 180,
                  color: kLightGreyColor,
                  child: Image.network(news.imageUrl, fit: BoxFit.cover),
                  // child: Image.network(item["image"]!, fit: BoxFit.cover),
                ),
              ),
      
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black54,
                        Colors.black87,
                      ],
                    ),
                  ),
                ),
              ),
      
              // !🔹 Category label (e.g., "Sports")
              Positioned(
                top: 18,
                left: 13,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF448AFF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                   news.category,
                  //  item["category"]!,
                    // "",
                    style: TextStyle(color: kWhiteColor, fontSize: 13),
                  ),
                ),
              ),
      
              // !📰 Bottom text (source, time, title)
              Positioned(
                left: 13,
                right: 13,
                bottom: 18,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // !🔸 Row for source name, verified icon, and time
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          news.author,
                          // item["source"]!,
                          // "",
                          style: TextStyle(
                            color: kWhiteColor.withOpacity(.9),
                            // fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
      
                        SizedBox(width: 4),
      
      
                        Container(
                          padding: const EdgeInsets.all(1),
                          decoration: BoxDecoration(
                            color: kBlueColor, // blue background
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            MdiIcons.check,
                            size: 13,
                            color: Colors.white,
                            fontWeight: FontWeight.bold, // white check
                          ),
                        ),
      
                        SizedBox(width: 6),
                        Text(
                          "• ${news.timeAgo}",
                          // "• ${item["time"]}",
                          // "",
                          style: TextStyle(
                            color: kWhiteColor.withOpacity(.7),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    Text(
                      news.title,
                      // item["title"]!,
                      // "",
                      style: TextStyle(
                        color: kWhiteColor,
                        fontSize: 17,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    
    );
  
  
  
  }


}

