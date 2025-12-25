import 'package:flutter/material.dart';
import 'package:gamingshop/provider/favorite_provider.dart';
import 'package:provider/provider.dart';
import 'package:gamingshop/provider/cart_provider.dart';
import 'package:gamingshop/Common/rating.dart';
import 'package:gamingshop/model/product.dart';
import 'package:gamingshop/constants.dart';
import 'image_size.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.game});
  final Product game;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppbar(context),
      body: Column(
        children: [
          detailImage(), // Now this will be found inside the class
          const ImageSize(),
          itemsDetails(), // Now this will be found inside the class
          Container(
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$${game.price}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 35,
                    color: kPrimaryTextColor,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    final cart = Provider.of<CartProvider>(context, listen: false);
                    cart.addToCart(game);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${game.name} added to cart!")),
                    );
                  },
                  child: Container(
                    height: 80,
                    width: 200,
                    decoration: BoxDecoration(
                      color: kSecondaryColor,
                      borderRadius: BorderRadius.circular(36),
                    ),
                    child: const Center(
                      child: Text(
                        "Add to Cart",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  // --- THESE METHODS MUST BE INSIDE THE DetailScreen CLASS ---

  Container itemsDetails() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            game.name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
              color: kPrimaryTextColor,
            ),
          ),
          const SizedBox(height: 10),
          const Rating(),
          Text(
            "Unleash your color with the arrival of four new styles. Each wireless controller comes loaded with the same DUALSHOCK 4 features.",
            style: TextStyle(fontSize: 18, color: kSecondaryColor),
          )
        ],
      ),
    );
  }

  SizedBox detailImage() {
    return SizedBox(
      height: 280,
      child: Stack(
        children: [
          Container(height: 200, color: kSelectCardBackgroundColor),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              alignment: Alignment.center,
              child: Hero(
                tag: game.imagePic,
                child: Image.asset(game.imagePic, height: 220, width: 330),
              ),
            ),
          )
        ],
      ),
    );
  }

  AppBar myAppbar(BuildContext context) {
    // HIGHLIGHT: Listen to the FavoriteProvider to update the icon state
    final favProvider = Provider.of<FavoriteProvider>(context);
    final isFav = favProvider.isFavorite(game);

    return AppBar(
      iconTheme: const IconThemeData(color: Colors.white),
      backgroundColor: kSelectCardBackgroundColor,
      elevation: 0,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 15),
          child: GestureDetector(
            onTap: () {
              // HIGHLIGHT: Call the toggle method
              favProvider.toggleFavorite(game);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isFav ? "Removed from Favorites" : "Added to Favorites!"),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            // HIGHLIGHT: Dynamically switch the icon based on favorite status
            child: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : Colors.white,
              size: 30,
            ),
          ),
        )
      ],
    );
  }
} // <--- THIS IS THE FINAL CLASS BRACKET