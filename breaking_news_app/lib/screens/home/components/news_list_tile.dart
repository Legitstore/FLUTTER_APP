import 'package:breaking_news_app/screens/home/models/news_model.dart';
import 'package:breaking_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';

class NewsListTile extends StatelessWidget {
  const NewsListTile({
    super.key, required this.news, required this.press, 
    
  });

  final NewsModel news;

  final VoidCallback press;


  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: press,
      child: Container(
        height: 100,
        width: size.width,
        margin: EdgeInsets.only(bottom: 10),
      
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    color: kLightGreyColor,
                    child: Image.network(news.imageUrl, fit: BoxFit.cover,),
                  ),
      
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black54.withOpacity(.1),
                            Colors.redAccent.withOpacity(.1),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
      
            SizedBox(width: 12),
      
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(news.category, style: TextStyle(color: kGreyColor)),
                  SizedBox(height: 7),
                  Text(
                    news.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: kBlackColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(height: 11),
      
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 10,
                        backgroundImage: NetworkImage(
                          news.profileImg,
                        ),
                      ),
                      SizedBox(width: 6),
      
                      Text(
                       news.author,
                        style: TextStyle(
                          color: kGreyColor,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text(
                        "•",
                        style: TextStyle(
                          color: kGreyColor,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text(
                        news.date,
                        style: TextStyle(
                          color: kGreyColor,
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







