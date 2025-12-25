import 'package:flutter/cupertino.dart';
import 'package:gamingshop/model/product.dart';

class FavoriteProvider with ChangeNotifier {
  final List<Product> _favoriteItems = [];

  List<Product> get favorites => _favoriteItems;

  void toggleFavorite(Product product) {
    if (_favoriteItems.contains(product)) {
      _favoriteItems.remove(product);
    } else {
      _favoriteItems.add(product);
    }
    notifyListeners(); // This triggers the UI to refresh
  }

  bool isFavorite(Product product) {
    return _favoriteItems.contains(product);
  }
}