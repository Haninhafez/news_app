import 'package:dio/dio.dart';
import 'package:news_app/models/articale_model.dart';

class Newservices {
  final Dio dio;
  Newservices(this.dio);
  final String _apiKey = "8160944ff8fc4899882839f5bed70bc1";
  Future<List<ArticaleModel>> getNews({required String category}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&category=$category&language=en&apiKey=$_apiKey",
      );
      Map<String, dynamic> jsonData = response.data;
      List<ArticaleModel> articles = [];
      for (var article in jsonData["articles"]) {
        ArticaleModel articaleModel = ArticaleModel.fromJson(article);

        articles.add(articaleModel);
      }
      return articles;
    } catch (e) {
      return [];
    }
  }
}
