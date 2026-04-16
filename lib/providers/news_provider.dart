import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/news_service.dart';

class NewsProvider with ChangeNotifier {
  List<News> _newsList = [];
  List<News> _filteredNewsList = [];
  bool _isLoading = false;
  String _error = '';

  List<News> get newsList => _filteredNewsList;
  bool get isLoading => _isLoading;
  String get error => _error;

  List<News> get favoriteNews => _newsList.where((news) => news.isFavorite).toList();

  final NewsService _newsService = NewsService();

  Future<void> fetchNews() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _newsList = await _newsService.fetchNews();
      _filteredNewsList = _newsList;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      _newsList = [];
      _filteredNewsList = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addNews(News news) async {
    try {
      final newNews = await _newsService.addNews(news);
      _newsList.insert(0, newNews);
      _filteredNewsList = List.from(_newsList);
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateNews(News news) async {
    try {
      await _newsService.updateNews(news);
      final index = _newsList.indexWhere((n) => n.id == news.id);
      if (index != -1) {
        _newsList[index] = news;
        _filteredNewsList = List.from(_newsList);
        notifyListeners();
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteNews(String id) async {
    try {
      await _newsService.deleteNews(id);
      _newsList.removeWhere((news) => news.id == id);
      _filteredNewsList = List.from(_newsList);
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  void toggleFavorite(String id) {
    final index = _newsList.indexWhere((news) => news.id == id);
    if (index != -1) {
      _newsList[index].isFavorite = !_newsList[index].isFavorite;
      notifyListeners();
    }
  }

  void searchNews(String query) {
    if (query.isEmpty) {
      _filteredNewsList = _newsList;
    } else {
      _filteredNewsList = _newsList
          .where((news) => news.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }
}
