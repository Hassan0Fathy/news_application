import 'package:dio/dio.dart';
import 'package:news_application/models/news_model.dart';

class NewsService {
  static Dio dio = Dio();

  static Future<NewsModel> fetchData(String category) async {
    try {
      final respnonse = await dio.get(
        'https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=a410b1724f84452c8df8a810efe34642',
      );

      return NewsModel.fromJson(respnonse.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  static Future<NewsModel> searchData() async {
    try {
      final respnonse = await dio.get(
        'https://newsapi.org/v2/top-headlines?country=us&apiKey=a410b1724f84452c8df8a810efe34642',
      );

      return NewsModel.fromJson(respnonse.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
