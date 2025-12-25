import 'package:flutter/material.dart';
import 'package:gamingshop/model/product.dart';

class ProductSearchDelegate extends SearchDelegate {
  final List<Product> productList;

  ProductSearchDelegate({required this.productList});

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    // Filters the product list based on the user's typed query
    final results = productList.where(
            (p) => p.name.toLowerCase().contains(query.toLowerCase())).toList();

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) => ListTile(
        title: Text(results[index].name),
        onTap: () {
          // Logic for navigating to the specific product detail screen
          close(context, null);
        },
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // Shows matching items in real-time as the user types
    final suggestions = productList.where(
            (p) => p.name.toLowerCase().contains(query.toLowerCase())).toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) => ListTile(
        title: Text(suggestions[index].name),
        onTap: () {
          query = suggestions[index].name;
          showResults(context);
        },
      ),
    );
  }
}