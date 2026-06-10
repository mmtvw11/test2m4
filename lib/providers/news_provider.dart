import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test4m/services/news_data_service.dart';


class NewsProvider extends ChangeNotifier {
  final NewsDataService _newsDataService = NewsDataService();

  List<dynamic> _articles = [];
  bool _isLoading = false;
  String? _error;

  List<dynamic> get articles => _articles;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchLatestNews({
    String? country,
    String? category,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _newsDataService.getLatestNews(
        country: country,
        category: category,
      );

      if (result['results'] != null) {
        _articles = result['results'] as List<dynamic>;
      } else {
        _articles = [];
      }
    } catch (e) {
      _error = e.toString();
      _articles = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchNews({
    required String query,
    String? country,
    String? category,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _newsDataService.searchNews(
        query: query,
        country: country,
        category: category,
      );

      if (result['results'] != null) {
        _articles = result['results'] as List<dynamic>;
      } else {
        _articles = [];
      }
    } catch (e) {
      _error = e.toString();
      _articles = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchByCountry(String countryCode) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _newsDataService.getNewsByCountry(countryCode);

      if (result['results'] != null) {
        _articles = result['results'] as List<dynamic>;
      } else {
        _articles = [];
      }
    } catch (e) {
      _error = e.toString();
      _articles = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchByCategory(String category) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _newsDataService.getNewsByCategory(category);

      if (result['results'] != null) {
        _articles = result['results'] as List<dynamic>;
      } else {
        _articles = [];
      }
    } catch (e) {
      _error = e.toString();
      _articles = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
