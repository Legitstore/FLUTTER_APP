import 'package:cnn_news_app/models/news_models.dart';
// import 'package:cnn_news_app/utils/local_storage.dart';
import 'package:flutter/material.dart';

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';


class BookmarkProvider extends ChangeNotifier {
  bool isLoading = true;
  bool showBanner = false; // NEW FLAG

  List<NewsModel> _bookmarked = [];

  List<NewsModel> get bookmarked => _bookmarked;

  BookmarkProvider() {
    _loadBookmarks();
  }

  // --------------------------
  // CHECK IF BOOKMARK EXISTS
  // --------------------------
  bool isBookmarked(String id) {
    return _bookmarked.any((item) => item.id == id);
  }

  // --------------------------
  // TOGGLE BOOKMARK
  // --------------------------
  void toggleBookmark(NewsModel news) async {
    final exists = isBookmarked(news.id);

    if (exists) {
      _bookmarked.removeWhere((item) => item.id == news.id);
    } else {
      _bookmarked.add(news);


       // Show banner when added
      showBanner = true;
      notifyListeners();

      // Auto-hide after 3 seconds
      Future.delayed(Duration(seconds: 3), () {
        showBanner = false;
        notifyListeners();
      });
    }

    await _saveBookmarks();

    notifyListeners();
  }

  // --------------------------
  // SAVE TO LOCAL STORAGE
  // --------------------------
  Future<void> _saveBookmarks() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> jsonList =
        _bookmarked.map((item) => json.encode(item.toJson())).toList();

    await prefs.setStringList('bookmarks', jsonList);
  }

  // --------------------------
  // LOAD FROM LOCAL STORAGE
  // --------------------------
  Future<void> _loadBookmarks() async {

    // ? to add a spinner start
    isLoading = true;
    notifyListeners();
    // ? to add a spinner end

    final prefs = await SharedPreferences.getInstance();

    List<String>? jsonList = prefs.getStringList('bookmarks');

    if (jsonList != null) {
      _bookmarked =
          jsonList.map((jsonItem) => NewsModel.fromJson(json.decode(jsonItem))).toList();
    }

    // ? to add a spinner start
    isLoading = false;
    notifyListeners();
    // ? to add a spinner end

    // notifyListeners();
  }

}








// class BookmarkProvider extends ChangeNotifier {
//   List<String> _bookmarkedIds = [];
//   final List<NewsModel> _allNews;

//   BookmarkProvider(this._allNews) {
//     loadBookmarks();
//   }

//   List<NewsModel> get bookmarkedNews => 
//       _allNews.where((n) => _bookmarkedIds.contains(n.id)).toList();

//   bool isBookmarked(String id) => _bookmarkedIds.contains(id);

//   void toggleBookmark(NewsModel news) {
//     if (isBookmarked(news.id)) {
//       _bookmarkedIds.remove(news.id);
//     } else {
//       _bookmarkedIds.add(news.id);
//     }

//     LocalStorage.saveBookmarks(_bookmarkedIds);
//     notifyListeners();
//   }

//   Future<void> loadBookmarks() async {
//     _bookmarkedIds = await LocalStorage.loadBookmarks();
//     notifyListeners();
//   }
// }













// import 'dart:convert';
// import 'package:cnn_news_app/models/news_models.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';


// class BookmarkProvider extends ChangeNotifier {
//   final List<NewsModel> _bookmarks = [];

//   List<NewsModel> get bookmarks => _bookmarks;

//   BookmarkProvider() {
//     _loadBookmarks();
//   }

//   bool isBookmarked(NewsModel news) {
//     return _bookmarks.any((item) => item.id == news.id);
//   }

//   void toggleBookmark(NewsModel news) async {
//     if (isBookmarked(news)) {
//       _bookmarks.removeWhere((item) => item.id == news.id);
//     } else {
//       _bookmarks.add(news);
//     }
//     notifyListeners();
//     await _saveBookmarks();
//   }

//   Future<void> _saveBookmarks() async {
//     final prefs = await SharedPreferences.getInstance();
//     final jsonList = _bookmarks.map((news) => jsonEncode(news.toJson())).toList();
//     await prefs.setStringList('bookmarks', jsonList);
//   }

//   Future<void> _loadBookmarks() async {
//     final prefs = await SharedPreferences.getInstance();
//     final jsonList = prefs.getStringList('bookmarks') ?? [];
//     _bookmarks.clear();
//     _bookmarks.addAll(jsonList.map((jsonStr) => NewsModel.fromJson(jsonDecode(jsonStr))));
//     notifyListeners();
//   }
// }
