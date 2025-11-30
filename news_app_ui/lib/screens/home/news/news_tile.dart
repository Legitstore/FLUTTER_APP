import 'package:flutter/material.dart';
import 'package:news_app_ui/screens/home/details/news_details_screen.dart';
import 'package:news_app_ui/screens/home/models/news_item.dart';
import 'package:news_app_ui/widgets/constants.dart';

class NewsTile extends StatelessWidget {
  final NewsItem item;

  const NewsTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => NewsDetailsScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    item.image,
                    height: 90,
                    width: 90,
                    fit: BoxFit.cover,
                  ),
                ),
                //! 🌈 Dark gradient overlay (for readable text)
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          // Color.fromARGB(136, 248, 129, 129),
                          // Color.fromARGB(136, 248, 129, 129),
                          // Color.fromARGB(137, 194, 20, 20),
                          // Color.fromARGB(221, 227, 107, 107),
                          Colors.black54,
                          Colors.black87,
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.category,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 5),

                  Text(
                    item.title,
                    style: const TextStyle(
                      color: kTextColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 10,
                            backgroundImage: NetworkImage(item.avatar),
                          ),

                          //! 🌈 Dark gradient overlay (for readable text)
                          Positioned.fill(
                            child: Container(
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(12),
                                  bottomRight: Radius.circular(12),
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                                
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    // Color.fromARGB(136, 248, 129, 129),
                                    // Color.fromARGB(136, 248, 129, 129),
                                    // Color.fromARGB(137, 194, 20, 20),
                                    // Color.fromARGB(221, 227, 107, 107),
                                    Colors.black54,
                                    Colors.black87,
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 6),

                      Text(
                        item.author,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),

                      const SizedBox(width: 8),
                      const Text(
                        '•',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 6),
                      Text(
                        item.date,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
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
