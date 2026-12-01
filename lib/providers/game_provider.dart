import 'package:flutter/foundation.dart';

import '../data/dummy_games.dart';
import '../models/game.dart';

class GameProvider extends ChangeNotifier {
  static const List<String> categories = [
    'Semua',
    'MOBA',
    'Battle Royale',
    'RPG',
  ];

  final List<Game> _games = dummyGames;
  final Set<String> _favoriteIds = {};
  String _query = '';
  String _selectedCategory = 'Semua';

  String get selectedCategory => _selectedCategory;

  int get favoriteCount => _favoriteIds.length;

  List<Game> get favoriteGames =>
      _games.where((g) => _favoriteIds.contains(g.id)).toList();

  List<Game> get filteredGames {
    return _games.where((g) {
      final matchQuery = g.name.toLowerCase().contains(_query.toLowerCase());
      final matchCategory =
          _selectedCategory == 'Semua' || g.category == _selectedCategory;
      return matchQuery && matchCategory;
    }).toList();
  }

  bool isFavorite(String id) => _favoriteIds.contains(id);

  void toggleFavorite(String id) {
    if (!_favoriteIds.remove(id)) _favoriteIds.add(id);
    notifyListeners();
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    _selectedCategory = value;
    notifyListeners();
  }
}
