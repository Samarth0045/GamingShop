import 'package:flutter/material.dart';
import 'package:gamingshop/provider/user_provider.dart';
import 'package:provider/provider.dart';
import '../model/product.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  void addToCart(Product product) {
    _items.add(product);
    notifyListeners(); // This tells the Cart Page to refresh automatically!
  }

  void removeItem(Product product){
    _items.remove(product);
    notifyListeners();
  }

  double get totalAmount {
    return _items.fold(0.0, (sum, item) => sum + item.price);
  }

  void clearCart(BuildContext context) {
   if (_items.isEmpty) return;

   final userProv = Provider.of<UserProvider>(context, listen: false);

   userProv.addOrder(List.from(_items));

   _items.clear();
   notifyListeners();

   ScaffoldMessenger.of(context).showSnackBar(
     const SnackBar(content: Text("Order Successful! Added to History.")),
   );
  }
}