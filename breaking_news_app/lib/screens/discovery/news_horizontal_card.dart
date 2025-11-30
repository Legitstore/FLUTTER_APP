import 'package:breaking_news_app/screens/home/models/news_model.dart';
import 'package:breaking_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';


class NewsHorizontalCard extends StatelessWidget {
  const NewsHorizontalCard({
    super.key,
    required this.size, required this.news, required this.press,
  });

  final Size size;
  final NewsModel news;

  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: kPadding10,
          vertical: kPadding10,
        ),
        width: size.width * 0.6,
        decoration: BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 16),
              blurRadius: 16,
              color: kBlackColor.withOpacity(.25),
            ),
          ],
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                height: 250,
                width: size.width,
                child: Image.network(
                  // "https://plus.unsplash.com/premium_photo-1661909267383-58991abdca51?w=600",
                  news.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kPadding15,
                vertical: kPadding15,
              ),
              child: Column(
                children: [
                  Text(
                    // "Killing of teacher and humans assault set jittery france",
                    news.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: kBlackColor,
                      letterSpacing: .5,
                    ),
                  ),
                  SizedBox(height: 9),
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 10,
                            backgroundImage: NetworkImage(
                              // "https://images.unsplash.com/photo-1594608661623-aa0bd3a69d98?w=600",
                              news.profileImg
                            ),
                          ),
                          SizedBox(width: 6),
                          Text(
                            // "World News",
                            news.category,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        // "170 Read",
                        "${news.readCount} Read",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}





