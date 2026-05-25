import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/news/cubit/bookmark/bookmark_states.dart';
import 'package:news_app/features/news/data/models/article_model.dart';
import 'package:news_app/features/news/data/repo/bookmark_repo.dart';

class BookmarkCubit extends Cubit<BookmarkStates> {
  BookmarkCubit() : super(BookmarkInitialState());

  static BookmarkCubit get(BuildContext context) => BlocProvider.of(context);

  final BookmarkRepo repo = BookmarkRepo();

  Future<void> fetchBookmarks() async {
    emit(BookmarkLoadingState());
    try {
      final bookmarks = await repo.getBookmarks();
      emit(BookmarkSuccessState(bookmarks));
    } catch (e) {
      emit(BookmarkErrorState(e.toString()));
    }
  }

  Future<void> toggleBookmark(ArticleModel article) async {
    try {
      final isBookmarked = await repo.isBookmarked(article.url ?? '');
      if (isBookmarked) {
        await repo.removeBookmark(article.url ?? '');
      } else {
        await repo.addBookmark(article);
      }
      await fetchBookmarks();
    } catch (e) {
      emit(BookmarkErrorState(e.toString()));
    }
  }

  Future<bool> isBookmarked(String url) async {
    return await repo.isBookmarked(url);
  }
}
