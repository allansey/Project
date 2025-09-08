import 'package:flutter/material.dart';
import '../models/program.dart';

class FavoritesProvider with ChangeNotifier {
  final List<Department> _favorites = [];

  List<Department> get favorites => _favorites;

  void addFavorite(Department program) {
    if (!_favorites.contains(program)) {
      _favorites.add(program);
      notifyListeners();
    }
  }

  void removeFavorite(Department program) {
    _favorites.remove(program);
    notifyListeners();
  }

  bool isFavorite(Department program) {
    return _favorites.contains(program);
  }
}
