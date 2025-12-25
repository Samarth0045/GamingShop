import 'package:flutter/material.dart';
import 'package:gamingshop/model/product.dart';

class UserProvider with ChangeNotifier {
  String? _name;
  String? _email;
  bool _isLoggedIn = false;


  String? get name => _name;
  String? get email => _email;
  bool get isLoggedIn => _isLoggedIn;

  void setUser(String name, String email) {
    _name = name;
    _email = email;
    _isLoggedIn = true;
    notifyListeners();
  }
  bool login(String email){
    if(_email == email) {
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }
  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateName(String text) {}

  void register(String name, String email) {
    _name = name;
    _email = email;
    _isLoggedIn = true;
    notifyListeners();
  }

  final List<Product> orderHistory = [];

  void addOrder(List<Product> items) {
    orderHistory.addAll(items);
    notifyListeners();
  }
}