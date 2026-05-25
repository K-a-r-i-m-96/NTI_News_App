import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/news/cubit/headlines/headlines_states.dart';
import 'package:news_app/features/news/data/repo/news_repo.dart';

class HeadlinesCubit extends Cubit<TopHeadlinesStates> {
  HeadlinesCubit() : super(TopHeadlinesInitialState()) {
    fetchArticles();
  }
  static HeadlinesCubit get(BuildContext context) => BlocProvider.of(context);

  final List<String> categories = [
    'business',
    'entertainment',
    'general',
    'health',
    'science',
    'sports',
    'technology',
  ];
  int categoryIndex = 0;
  void onCategoryChanged(int newIndex) {
    categoryIndex = newIndex;
    fetchArticles();
  }

  final NewsRepo repo = NewsRepo();
  final TextEditingController search = TextEditingController();

  Future<void> fetchArticles() async {
    emit(TopHeadlinesLoadingState());
    var result = await repo.fetchTopHeadlines(
      category: categories[categoryIndex],
      search: search.text,
    );
    result.fold(
      (error) {
        emit(TopHeadlinesErrorState(error: error));
      },
      (model) {
        emit(TopHeadlinesSuccessState(responseModel: model));
      },
    );
  }
}
