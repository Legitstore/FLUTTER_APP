

class NewsModel {
  final String id;
  final String authorImage;
  final String author;
  final String timeAgo;
  final String title;
  final String subTitle;
  final String newsImage;
  final String publisherName;
  final String readingTime;
  final List<String> paragraphs;

  NewsModel({
    required this.id,
    required this.authorImage,
    required this.author,
    required this.timeAgo,
    required this.title,
    required this.subTitle,
    required this.newsImage,
    required this.publisherName,
    required this.readingTime,
    required this.paragraphs,
  });

  // -------------------------
  // Convert NewsModel to JSON
  // -------------------------
  Map<String, dynamic> toJson() => {
        "id": id,
        "authorImage": authorImage,
        "author": author,
        "timeAgo": timeAgo,
        "title": title,
        "subTitle": subTitle,
        "newsImage": newsImage,
        "publisherName": publisherName,
        "readingTime": readingTime,
        "paragraphs": paragraphs,
      };

  // -------------------------
  // Rebuild NewsModel from JSON
  // -------------------------
  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json["id"],
      authorImage: json["authorImage"],
      author: json["author"],
      timeAgo: json["timeAgo"],
      title: json["title"],
      subTitle: json["subTitle"],
      newsImage: json["newsImage"],
      publisherName: json["publisherName"],
      readingTime: json["readingTime"],
      paragraphs: List<String>.from(json["paragraphs"]),
    );
  }


   // 🔹 DYNAMIC READING TIME
  // Calculates the estimated reading time based on words
  String get estimatedReadingTime {
    // Combine all paragraphs
    final allText = paragraphs.join(" ");

    // Count words
    final wordCount = allText.split(RegExp(r'\s+')).length;

    // Average reading speed = 200 words per minute
    final minutes = (wordCount / 200).ceil();

    // Return as a string
    return "$minutes min";
  }


}













// class NewsModel {
//   final String id;
//   final String authorImage;
//   final String author;  
//   final String timeAgo;
//   final String title;
//   final String subTitle;
//   final String newsImage;
//   final String publisherName;
//   final String readingTime;
//   final List<String> paragraphs;

//   NewsModel({
//     required this.id,
//     required this.authorImage,
//     required this.author,
//     required this.timeAgo,
//     required this.title,
//     required this.subTitle,
//     required this.newsImage,
//     required this.publisherName,
//     required this.readingTime,
//     required this.paragraphs,
//   });

//   // Convert NewsModel to Map for saving locally
//   Map<String, dynamic> toJson() => {
//   // Map<String, dynamic> toMap() => {
//         "id": id,
//         "authorImage": authorImage,
//         "author": author,
//         "timeAgo": timeAgo,
//         "title": title,
//         "subTitle": subTitle,
//         "newsImage": newsImage,
//         "publisherName": publisherName,
//         "readingTime": readingTime,
//         "paragraphs": paragraphs,
//       };

      


//   // Rebuild from Map
//   factory NewsModel.fromJson(Map<String, dynamic> json)(
//   // factory NewsModel.fromMap(Map<String, dynamic> map) => NewsModel(
//         id: map["id"],
//         authorImage: map["authorImage"],
//         author: map["author"],
//         timeAgo: map["timeAgo"],
//         title: map["title"],
//         subTitle: map["subTitle"],
//         newsImage: map["newsImage"],
//         publisherName: map["publisherName"],
//         readingTime: map["readingTime"],
//         paragraphs: List<String>.from(map["paragraphs"]),
//       );
// }














// // class NewsModel {
// //   final String id;
// //   final String authorImage;
// //   final String author;  
// //   final String timeAgo;
// //   final String title;
// //   final String newsImage;
// //   final String subTitle;
// //   final String readingTime;
// //   final String? publisherName;
// //   final List<String> paragraphs;


  

// //   NewsModel({
// //     required this.id,
// //     required this.authorImage,
// //     required this.author,
// //     required this.timeAgo,
// //     required this.title,
// //     required this.newsImage,
// //     required this.subTitle,
// //     required this.readingTime,
// //     this.publisherName,
// //     required this.paragraphs,
    
// //   });


// //   // ? FOR BOOKMARK PURPOSE 

// // Map<String, dynamic> toJson() {
// //   return {
// //     'id': id,
// //     'authorImage': authorImage,
// //     'author': author,
// //     'timeAgo': timeAgo,
// //     'title': title,
// //     'newsImage': newsImage,
// //     'subTitle': subTitle,
// //     'readingTime': readingTime,
// //     'publisherName': publisherName,
// //     'paragraphs': paragraphs,
// //   };
// // }

// //   factory NewsModel.fromJson(Map<String, dynamic> json) {
// //     return NewsModel(
// //       id: json['id'],
// //       authorImage: json['authorImage'],
// //       author: json['author'],
// //       timeAgo: json['timeAgo'],
// //       title: json['title'],
// //       newsImage: json['newsImage'],
// //       subTitle: json['subTitle'],
// //       readingTime: json['readingTime'],
// //       publisherName: json['publisherName'],
// //       paragraphs: List<String>.from(json['paragraphs']),
// //     );
// //   }
// // }





