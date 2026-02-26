import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class NewsServices {
  final Dio dio;

  NewsServices({required this.dio});

  Future<List<ArticleModel>> getTopHeadlines({required String category}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?apiKey=a8c77306ccb94261adc90adbd18a1746&country=us&category=$category",
      );
      Map<String, dynamic> jsonData = response.data;

      List<ArticleModel> articles = [];

      for (var article in jsonData['articles']) {
        articles.add(
          ArticleModel(
            image: article['urlToImage'],
            title: article['title'],
            subtitle: article['description'],
            url: article['url']
          ),
        );
      }

      return articles;
    } catch (e) {
      return [];
    }
  }
}
