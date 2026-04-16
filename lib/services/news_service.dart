import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/ article.dart';

class NewsService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  Future<List<Article>> fetchArticles() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Không thể tải dữ liệu từ API.');
    }
  }
}