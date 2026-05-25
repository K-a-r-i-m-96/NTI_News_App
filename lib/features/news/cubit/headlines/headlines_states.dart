import 'package:news_app/features/news/data/models/article_model.dart';

abstract class TopHeadlinesStates {}

class TopHeadlinesInitialState extends TopHeadlinesStates {}

class TopHeadlinesLoadingState extends TopHeadlinesStates {}

class TopHeadlinesSuccessState extends TopHeadlinesStates {
  final FetchArticlesResponseModel responseModel;
  TopHeadlinesSuccessState({required this.responseModel});
}

class TopHeadlinesErrorState extends TopHeadlinesStates {
  final String error;
  TopHeadlinesErrorState({required this.error});
}
