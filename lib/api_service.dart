import 'dart:convert';
import 'package:http/http.dart' as http;
import 'article_model.dart';

class ApiService {
  final String _baseUrl = "https://api.spaceflightnewsapi.net/v4/articles/?limit=20";

  Future<List<Article>> fetchNews() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body)['results'];
      return data.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Gagal mengambil berita');
    }
  }
}