import 'package:flutter/material.dart';
import 'package:gamingshop/provider/favorite_provider.dart';
import 'package:provider/provider.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});
  
  @override
  Widget build(BuildContext context){
    final favProvider = Provider.of<FavoriteProvider>(context);
    final favoriteList = favProvider.favorites;
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Wishlist"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: favoriteList.isEmpty
        ? const Center(child: Text("No favorite added yet!"))
        : ListView.builder(
        itemCount: favoriteList.length,
        itemBuilder: (context, index) {
          final product = favoriteList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: ListTile(
              leading: Image.asset(product.imagePic, width: 50),
              title: Text(product.name),
              subtitle: Text("\$${product.price}"),
              trailing: IconButton(
                icon: const Icon(Icons.favorite, color: Colors.red),
                onPressed: () {
                  favProvider.toggleFavorite(product);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}