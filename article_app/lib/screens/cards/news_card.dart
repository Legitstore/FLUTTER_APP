import 'package:article_app/screens/models/news_model.dart';
import 'package:flutter/material.dart';


class NewsCard extends StatelessWidget {
  final NewsItem newsItem;

  const NewsCard({super.key, required this.newsItem});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              newsItem.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
            // child: Image.asset(
            //   newsItem.image,
            //   width: 80,
            //   height: 80,
            //   fit: BoxFit.cover,
            // ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(newsItem.category,
                    style: TextStyle(color: Colors.grey[600])),
                const SizedBox(height: 4),
                Text(newsItem.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 16)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(newsItem.author,
                        style: TextStyle(color: Colors.grey[600])),
                    const SizedBox(width: 8),
                    Text(newsItem.date,
                        style: TextStyle(color: Colors.grey[600])),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
