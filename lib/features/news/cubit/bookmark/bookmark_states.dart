import 'package:news_app/features/news/data/models/article_model.dart';

abstract class BookmarkStates {}

class BookmarkInitialState extends BookmarkStates {}

class BookmarkLoadingState extends BookmarkStates {}

class BookmarkSuccessState extends BookmarkStates {
  final List<ArticleModel> bookmarks;
  BookmarkSuccessState(this.bookmarks);
}

class BookmarkErrorState extends BookmarkStates {
  final String error;
  BookmarkErrorState(this.error);
}
