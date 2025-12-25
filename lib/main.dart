import 'package:flutter/material.dart';
import 'package:gamingshop/provider/cart_provider.dart';
import 'package:gamingshop/provider/favorite_provider.dart';
import 'package:gamingshop/provider/user_provider.dart';
import 'package:provider/provider.dart';
import 'constants.dart';
import 'screen/home/home_screen.dart';

void main() {
  runApp(
      MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (context) => CartProvider()),
            ChangeNotifierProvider(create: (context) => UserProvider()),
            ChangeNotifierProvider(create: (context) => FavoriteProvider()),
          ],
      child: const MyApp(),
      ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: kBackgroundColor,
      ),
      home: const HomeScreen(),
    );
  }
}
