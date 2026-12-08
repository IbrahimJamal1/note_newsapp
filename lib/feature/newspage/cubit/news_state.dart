import 'package:note_newsapp/feature/newspage/model/model.dart';

abstract class NewsState {}

class NewsInitial extends NewsState {}

class NewsLoading extends NewsState {}

class NewsSuccess extends NewsState {
  final List<NewsModel> news;

  NewsSuccess(this.news);
}

class NewsFailure extends NewsState {
  final String error;

  NewsFailure(this.error);
}