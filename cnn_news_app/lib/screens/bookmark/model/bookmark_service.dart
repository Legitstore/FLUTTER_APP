import 'package:cnn_news_app/models/news_data.dart';
import 'package:cnn_news_app/models/news_models.dart';
import 'package:shared_preferences/shared_preferences.dart';



class BookmarkService {
  static const String bookmarkKey = "bookmarked_ids";

  // SAVE bookmark
  static Future<void> addBookmark(String id) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> list = prefs.getStringList(bookmarkKey) ?? [];
    if (!list.contains(id)) {
      list.add(id);
      await prefs.setStringList(bookmarkKey, list);
    }
  }

  // REMOVE bookmark
  static Future<void> removeBookmark(String id) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> list = prefs.getStringList(bookmarkKey) ?? [];
    list.remove(id);
    await prefs.setStringList(bookmarkKey, list);
  }

  // CHECK if bookmarked
  static Future<bool> isBookmarked(String id) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> list = prefs.getStringList(bookmarkKey) ?? [];
    return list.contains(id);
  }

  // GET bookmarked IDs
  static Future<List<String>> getBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(bookmarkKey) ?? [];
  }

  // GET bookmarked news objects
  static Future<List<NewsModel>> getBookmarkedNews() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> ids = prefs.getStringList(bookmarkKey) ?? [];

    List<NewsModel> all = demoNews;  // your local list

    return all.where((n) => ids.contains(n.id)).toList();
  }
}







// class BookmarkService {
//   static const String key = "bookmarked_ids";

//   // Get all bookmarked items
//   static Future<List<String>> getBookmarks() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getStringList(key) ?? [];
//   }

//   // Check if a news is bookmarked
//   static Future<bool> isBookmarked(String id) async {
//     final bookmarks = await getBookmarks();
//     return bookmarks.contains(id);
//   }

//   // Add bookmark
//   static Future<void> addBookmark(String id) async {
//     final prefs = await SharedPreferences.getInstance();
//     final bookmarks = await getBookmarks();

//     if (!bookmarks.contains(id)) {
//       bookmarks.add(id);
//       await prefs.setStringList(key, bookmarks);
//     }
//   }

//   // Remove bookmark
//   static Future<void> removeBookmark(String id) async {
//     final prefs = await SharedPreferences.getInstance();
//     final bookmarks = await getBookmarks();

//     if (bookmarks.contains(id)) {
//       bookmarks.remove(id);
//       await prefs.setStringList(key, bookmarks);
//     }
//   }
// }


