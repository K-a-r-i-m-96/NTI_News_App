import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/news/cubit/search/search_states.dart';
import 'package:news_app/features/news/data/repo/news_repo.dart';

class SearchCubit extends Cubit<SearchStates> {
  SearchCubit() : super(SearchInitialState());

  static SearchCubit get(BuildContext context) => BlocProvider.of(context);

  final NewsRepo repo = NewsRepo();
  final TextEditingController searchController = TextEditingController();

  final List<String> categories = [
    'all',
    'business',
    'entertainment',
    'general',
    'health',
    'science',
    'sports',
    'technology'
  ];
  int categoryIndex = 0;

  void onCategoryChanged(int newIndex) {
    categoryIndex = newIndex;
    search();
  }

  Future<void> search() async {
    if (searchController.text.isEmpty) return;

    emit(SearchLoadingState());

    final category =
        categories[categoryIndex] == 'all' ? null : categories[categoryIndex];

    var result = await repo.fetchTopHeadlines(
      category: category,
      search: searchController.text,
    );

    result.fold(
      (error) => emit(SearchErrorState(error: error)),
      (model) => emit(SearchSuccessState(responseModel: model)),
    );
  }

  void clearSearch() {
    searchController.clear();
    emit(SearchInitialState());
  }
}
