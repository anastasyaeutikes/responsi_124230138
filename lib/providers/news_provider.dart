import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/news_item.dart';
import '../services/api_service.dart';

class NewsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<NewsItem> _articles = [];
  bool _isLoading = false;
  
  // Favorites
  List<NewsItem> _favorites = [];

  List<NewsItem> get articles => _articles;
  List<NewsItem> get favorites => _favorites;
  bool get isLoading => _isLoading;

  Future<void> fetchNews(String category) async {
    _isLoading = true;
    notifyListeners();
    try {
      _articles = await _apiService.fetchData(category);
    } catch (e) {
      print(e);
      _articles = [];
    }
    _isLoading = false;
    notifyListeners();
  }

  
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? favString = prefs.getString('favorites');
    if (favString != null) {
      final List<dynamic> jsonList = json.decode(favString);
      _favorites = jsonList.map((e) => NewsItem.fromJson(e)).toList();
    }
    notifyListeners();
  }

  Future<void> toggleFavorite(NewsItem item) async {
    final isExist = _favorites.any((element) => element.id == item.id);
    if (isExist) {
      _favorites.removeWhere((element) => element.id == item.id);
    } else {
      _favorites.add(item);
    }
    await _saveFavoritesToPrefs();
    notifyListeners();
  }

  Future<void> removeFavorite(int id) async {
    _favorites.removeWhere((element) => element.id == id);
    await _saveFavoritesToPrefs();
    notifyListeners();
  }

  Future<void> _saveFavoritesToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = json.encode(_favorites.map((e) => e.toJson()).toList());
    await prefs.setString('favorites', encodedData);
  }

  bool isFavorite(int id) {
    return _favorites.any((item) => item.id == id);
  }
}