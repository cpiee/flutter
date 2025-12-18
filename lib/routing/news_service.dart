import 'dart:convert';
import 'package:http/http.dart' as http;
import 'article.dart';

class NewsService {
  static const String _apiKey = 'eaf47be77b3148e0b8e80bb4ffdd2250';
  static const String _url =
      'https://newsapi.org/v2/top-headlines?country=us&apiKey=$_apiKey';

  Future<List<Article>> fetchNews() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      return (data['articles'] as List)
          .map((e) => Article.fromJson(e))
          // 👇 ẨN BÀI RÁC
          .where((a) =>
              a.title.isNotEmpty &&
              a.title != '[Removed]' &&
              a.url.isNotEmpty &&
              a.imageUrl.isNotEmpty) // ❗ bắt buộc có ảnh
          .toList();
    } else {
      throw Exception('Không tải được tin tức');
    }
  }
}
