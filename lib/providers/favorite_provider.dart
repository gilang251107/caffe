import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _favorites = [];

  List<Map<String, dynamic>> get favorites => _favorites;

  bool isFavorite(String name) {
    return _favorites.any((p) => p["name"] == name);
  }

  void toggleFavorite(Map<String, dynamic> product) {
    if (isFavorite(product["name"])) {
      removeFavorite(product);
    } else {
      addFavorite(product);
    }
  }

  void addFavorite(Map<String, dynamic> product) {
    if (!isFavorite(product["name"])) {
      _favorites.add(product);
      notifyListeners();
    }
  }

  void removeFavorite(Map<String, dynamic> product) {
    _favorites.removeWhere((p) => p["name"] == product["name"]);
    notifyListeners();
  }
}
