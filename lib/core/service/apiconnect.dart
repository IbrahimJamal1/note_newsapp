import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();

  Future<Response> getNews() async {
    try {
      final response = await dio.get(
        'https://gnews.io/api/v4/top-headlines',
        queryParameters: {
          'category': 'general',
          'lang': 'en',
          'max': 10,
          'apikey': 'f1f500c40aab1e3c04c531abd0b1403a',
          'ts': DateTime.now().millisecondsSinceEpoch,
        },
      );

      return response;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }
}
