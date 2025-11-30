class NewsModel {
  final String category;
  final String title;
  final String imageUrl;
  final String profileImg;
  final String author;
  final String date;
  final String timeAgo;
  final String readCount;
  // final String? content2;

  final List<String> paragraphs;


  NewsModel({
    required this.category,
    required this.title,
    required this.imageUrl,
    required this.profileImg,
    required this.author,
    required this.date,
    required this.timeAgo,
    required this.readCount,
    // required this.content,
    // this.content2,
    required this.paragraphs,
  });
}
