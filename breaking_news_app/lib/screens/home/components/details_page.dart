
import 'package:breaking_news_app/screens/home/models/news_model.dart';
import 'package:breaking_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class DetailsPage extends StatelessWidget {
  final NewsModel news;

  const DetailsPage({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Transparent background to allow image and gradient to show through
      backgroundColor: Colors.transparent,

      // Custom AppBar with transparent background and no elevation
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,

        // Back button styled as a circular icon
        leading: Center(
          child: CircleAvatar(
            backgroundColor: Colors.grey.shade500,
            child: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(MdiIcons.chevronLeft, color: kWhiteColor, size: 25,),
            ),
          ),
        ),

        // Action buttons: bookmark and more options
        actions: [
          CircleAvatar(
            backgroundColor: Colors.grey.shade500,
            child: IconButton(
              onPressed: () {},
              icon: Icon(MdiIcons.bookmarkOutline, color: kWhiteColor),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: Colors.grey.shade500,
            child: IconButton(
              onPressed: () {},
              icon: Icon(MdiIcons.dotsHorizontal, color: kWhiteColor),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),

      // Allows body to extend behind the AppBar
      extendBodyBehindAppBar: true,

      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Background image at the top of the screen
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Align(
              alignment: Alignment.topCenter,
              child: SizedBox(
                height: MediaQuery.of(context).size.height / 2,
                width: double.infinity,
                child: Image.network(
                  // "https://images.unsplash.com/photo-1605050825077-289f85b6cf43?w=600",
                  news.imageUrl,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
          ),

          // Gradient overlay for better text readability
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black54, Colors.black87],
                ),
              ),
            ),
          ),

          // Text content positioned over the image
          Positioned(
            top: 270,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: kBlueColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    // "Sports",
                    news.category,
                    style: TextStyle(color: kWhiteColor, fontSize: 14),
                  ),
                ),

                const SizedBox(height: 12),

                // News headline
                Text(
                  // "Alexander wears modified helmet in road races",
                  news.title,
                  style: TextStyle(
                    color: kWhiteColor,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 6),

                // Trending label and timestamp
                Text(
                  // "Trending • 6 hours ago",
                  "Trending •  ${news.timeAgo}",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),

                 const SizedBox(height: 6),
              ],
            ),
          ),

          // Bottom sheet with article content
          Container(
            height: MediaQuery.of(context).size.height / 2,
            decoration: BoxDecoration(
              color: kWhiteColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: SingleChildScrollView(
              child: Padding(
                // padding: const EdgeInsets.all(16.0),
                padding: EdgeInsets.symmetric(
                  horizontal: kDefaultPadding,
                  vertical: kDefaultPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //? Author and source info
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage:  NetworkImage(
                            news.profileImg,
                            // "https://imgs.search.brave.com/hnNk5RE_X13M9Yaz6qw9J4HqixdneIeXTNYnprzva8M/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9tZWRp/YS5jbm4uY29tL2Fw/aS92MS9pbWFnZXMv/c3RlbGxhci9wcm9k/L2Nubi1ob3Jpem9u/LWNubi0xOTIweDEw/ODAtdGlsZXMtMDgw/OC0yMDI1MTAxNDE1/Mjc1ODgzNC5wbmc_/Yz0xNng5JnE9d182/MzAsY19maWxs",
                            
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          // "CNN Indonesia",
                          // news.author,
                          news.author,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: kBlackColor,
                          ),
                        ),
                        SizedBox(width: 4),

                        Icon(Icons.check_circle, color: Colors.blue, size: 18),
                      ],
                    ),
          
                    SizedBox(height: 20),
          
                    // Article paragraph 1
                    // Text(
                    //   news.content,
                    //   textAlign: TextAlign.justify,
                    //   style: TextStyle(fontSize: 15, height: 1.5, color: kBlackColor),
                    // ),
                    // SizedBox(height: 15),


                    // if (news.content2 != null)
                    // Text(
                    //   news.content2!,
                    //   textAlign: TextAlign.justify,
                    //   style: TextStyle(fontSize: 15, height: 1.5, color: kBlackColor),
                    // ),

                    for (String para in news.paragraphs)
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: kPadding15
                      ),
                      child: Text(
                        para,
                        textAlign: TextAlign.justify,
                        style: TextStyle(fontSize: 15, height: 1.5, color: kBlackColor, fontWeight: FontWeight.bold),
                      ),
                    ),


          
                   
                  ],
                ),
              ),
            ),
          ),
        
        
        ],
      ),
    );
  
  
  }
}





