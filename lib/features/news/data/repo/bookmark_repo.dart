import 'dart:convert';
import 'package:news_app/core/cache/cache_helper.dart';
import 'package:news_app/features/news/data/models/article_model.dart';

class BookmarkRepo {
  static const String _bookmarkKey = 'bookmarked_articles';

  Future<List<ArticleModel>> getBookmarks() async {
    String? data = CacheHelper.getValue(_bookmarkKey);
    if (data == null) return [];
    List<dynamic> jsonList = jsonDecode(data);
    return jsonList.map((e) => ArticleModel.fromJson(e)).toList();
  }

  Future<void> addBookmark(ArticleModel article) async {
    List<ArticleModel> bookmarks = await getBookmarks();
    if (!bookmarks.any((element) => element.url == article.url)) {
      bookmarks.add(article);
      await _saveBookmarks(bookmarks);
    }
  }

  Future<void> removeBookmark(String url) async {
    List<ArticleModel> bookmarks = await getBookmarks();
    bookmarks.removeWhere((element) => element.url == url);
    await _saveBookmarks(bookmarks);
  }

  Future<bool> isBookmarked(String url) async {
    List<ArticleModel> bookmarks = await getBookmarks();
    return bookmarks.any((element) => element.url == url);
  }

  Future<void> _saveBookmarks(List<ArticleModel> bookmarks) async {
    String data = jsonEncode(bookmarks.map((e) => e.toJson()).toList());
    await CacheHelper.setValue(_bookmarkKey, data);
  }
}
