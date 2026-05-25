import 'package:news_app/features/news/data/models/article_model.dart';

abstract class SearchStates {}

class SearchInitialState extends SearchStates {}

class SearchLoadingState extends SearchStates {}

class SearchSuccessState extends SearchStates {
  final FetchArticlesResponseModel responseModel;
  SearchSuccessState({required this.responseModel});
}

class SearchErrorState extends SearchStates {
  final String error;
  SearchErrorState({required this.error});
}
