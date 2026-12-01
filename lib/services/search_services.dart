import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class SearchServices {
  static Dio dio = Dio();
  static String apiKey = 'apiKey=a410b1724f84452c8df8a810efe34642';
  static String baseUrl = 'https://newsapi.org/v2/everything?q=';

  static Future<Articles> Serch(String q) async {
    try {
      Response response = await dio.get('${baseUrl}${q}&${apiKey}');
      return Articles.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception('dio error is:${dioError.toString()}');
    } catch (other) {
      throw Exception('other error is : ${other.toString()}');
    }
  }
}
