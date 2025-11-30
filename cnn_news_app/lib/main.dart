// import 'package:cnn_news_app/models/news_data.dart';
import 'package:cnn_news_app/navbar/custom_bottom_navbar.dart';
import 'package:cnn_news_app/screens/bookmark/providers/bookmark_provider.dart';
import 'package:cnn_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// void main() {
//   runApp(const MyApp());
// }



void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => BookmarkProvider(),
      child: MyApp(),
    ),
  );
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CNN News App ui',
      theme: ThemeData(
        textTheme: Theme.of(context).textTheme.apply(bodyColor: kWhiteColor),
        visualDensity: VisualDensity.adaptivePlatformDensity,       
      ),
      home: CustomBottomNavbar(),
    );
  }
}

