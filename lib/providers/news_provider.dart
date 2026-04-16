import 'package:flutter/material.dart';

import '../models/ article.dart';
import '../services/news_service.dart';

class NewsProvider extends ChangeNotifier {
  final NewsService newsService;

  NewsProvider(this.newsService);

  List<Article> _articles = [];
  List<Article> _filteredArticles = [];
  final List<Article> _favoriteArticles = [];

  bool _isLoading = false;
  String _errorMessage = '';
  String _searchQuery = '';

  List<Article> get articles => _filteredArticles;
  List<Article> get favoriteArticles => _favoriteArticles;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  Future<void> fetchArticles() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final result = await newsService.fetchArticles();
      _articles = result;
      _applySearch();
    } catch (e) {
      _errorMessage = 'Đã xảy ra lỗi khi tải dữ liệu. Vui lòng thử lại.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshArticles() async {
    try {
      final result = await newsService.fetchArticles();
      _articles = result;
      _applySearch();
      _errorMessage = '';
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Làm mới thất bại. Kiểm tra kết nối mạng.';
      notifyListeners();
    }
  }

  void searchArticles(String query) {
    _searchQuery = query;
    _applySearch();
    notifyListeners();
  }

  void _applySearch() {
    if (_searchQuery.trim().isEmpty) {
      _filteredArticles = List.from(_articles);
    } else {
      _filteredArticles = _articles
          .where(
            (article) => article.title.toLowerCase().contains(
          _searchQuery.toLowerCase(),
        ),
      )
          .toList();
    }
  }

  bool isFavorite(Article article) {
    return _favoriteArticles.any((item) => item.id == article.id);
  }

  void toggleFavorite(Article article) {
    final index = _favoriteArticles.indexWhere((item) => item.id == article.id);
    if (index >= 0) {
      _favoriteArticles.removeAt(index);
    } else {
      _favoriteArticles.add(article);
    }
    notifyListeners();
  }
}