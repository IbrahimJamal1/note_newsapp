import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_newsapp/core/service/apiconnect.dart';
import 'package:note_newsapp/feature/newspage/model/model.dart';

import 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(NewsInitial());

  final ApiService apiService = ApiService();

  List<NewsModel> newsList = [];

  Future<void> getNews() async {
    emit(NewsLoading());

    try {
      final response = await apiService.getNews();

      List articles = response.data['articles'];

      newsList = articles
          .map((article) => NewsModel.fromJson(article))
          .toList();

      emit(NewsSuccess(newsList));
    } catch (e) {
      emit(NewsFailure(e.toString()));
    }
  }
}
