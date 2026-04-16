import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsService {
  String get apiUrl => 'https://jsonplaceholder.typicode.com/posts';

  Future<List<News>> fetchNews() async {
    try {
      final response = await http.get(Uri.parse(apiUrl)).timeout(const Duration(seconds: 15));
      
      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(utf8.decode(response.bodyBytes));
        return body.map((dynamic item) => News.fromJson(item)).toList();
      } else {
        throw Exception('Lỗi Server (${response.statusCode})');
      }
    } on SocketException catch (e) {
      throw Exception('Lỗi mạng (Socket): ${e.message}. Hãy kiểm tra Internet.');
    } on TimeoutException {
      throw Exception('Kết nối quá lâu (Timeout). Vui lòng thử lại.');
    } catch (e) {
      throw Exception('Lỗi chi tiết: ${e.toString()}');
    }
  }

  Future<News> addNews(News news) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'title': news.title,
          'body': news.content,
          'userId': 1,
        }),
      );

      if (response.statusCode == 201) {
        final body = jsonDecode(response.body);
        return News(
          id: body['id'].toString(),
          title: news.title,
          description: news.description,
          content: news.content,
          imageUrl: news.imageUrl,
          publishedAt: DateTime.now(),
        );
      } else {
        throw Exception('Lỗi khi thêm tin tức (${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Lỗi: ${e.toString()}');
    }
  }

  Future<News> updateNews(News news) async {
    try {
      final response = await http.put(
        Uri.parse('$apiUrl/${news.id}'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'id': news.id,
          'title': news.title,
          'body': news.content,
          'userId': 1,
        }),
      );

      if (response.statusCode == 200) {
        return news;
      } else {
        throw Exception('Lỗi khi cập nhật tin tức (${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Lỗi: ${e.toString()}');
    }
  }

  Future<void> deleteNews(String id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));

      if (response.statusCode != 200) {
        throw Exception('Lỗi khi xóa tin tức (${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Lỗi: ${e.toString()}');
    }
  }
}
