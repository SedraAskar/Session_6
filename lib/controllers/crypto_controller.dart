import 'package:material_ui/material_ui.dart';

class ControllerCrypto extends ChangeNotifier{
  final Set<String> _favorites = {};
  Set<String> get favorites => _favorites;
  int get favoriteCount => _favorites.length;
  bool isFavorite(String symbol) => _favorites.contains(symbol);
  void toggleFavorite(String symbol){
    // remove() returns false when the symbol was not a favorite yet.
    if(!_favorites.remove(symbol)) _favorites.add(symbol);
    notifyListeners();
  }
}