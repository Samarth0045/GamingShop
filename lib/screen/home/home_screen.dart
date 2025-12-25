import 'package:flutter/material.dart';
import 'package:gamingshop/constants.dart';
import 'package:gamingshop/model/product.dart';
import 'package:gamingshop/product_search.dart';
import 'package:gamingshop/screen/home/product_list.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'botton_nav_bar.dart';

import 'package:gamingshop/screen/favorite/favorite_screen.dart';
import 'package:gamingshop/screen/cart/cart_screen.dart';
import 'package:gamingshop/screen/profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // NEW: Navigation State
  int _currentIndex = 0;

  // NEW: List of all pages
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const HomeBody(),        // Index 0
      const FavoriteScreen(),  // Index 1: Changed from Center text
      const CartScreen(),      // Index 2: Changed from Center text
      const ProfileScreen(),   // Index 3: Changed from Center text
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // UPDATED: Pass index and callback to your custom nav bar
      extendBody: true,
      bottomNavigationBar: MyBottomNavigationBar(
        selectedIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      // UPDATED: Use IndexedStack to switch pages and maintain scroll state
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
    );
  }
}

// --- MOVE YOUR HOME UI CODE HERE ---
class HomeBody extends StatefulWidget {
  const HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  List<String> category = [
    "Controllers",
    "Headsets",
    "Keyboards",
    "Speakers",
    "VR Accessories"
  ];
  int currentSelectItems = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView( // Fixes the bottom overflow error
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20), // Padding for Status Bar
          myAppBarItems(),
          welcomeText(),
          const SizedBox(height: 5),
          categorySelection(),
          ProductList(
            selectedCategory: category[currentSelectItems],
          ),
        ],
      ),
    );
  }

  // --- Keep your existing UI methods inside this class ---

  SizedBox categorySelection() {
    return SizedBox(
      height: 35,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: category.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  currentSelectItems = index;
                });
              },
              child: Container(
                  padding: const EdgeInsets.only(left: 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category[index],
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: currentSelectItems == index
                                ? kSecondaryColor
                                : kSecondTextColor),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        height: 3,
                        width: 40,
                        color: currentSelectItems == index
                            ? kSecondaryColor
                            : Colors.transparent,
                      )
                    ],
                  )),
            );
          }),
    );
  }

  Container welcomeText() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
      child: const Text(
        "Welcome to \nPlaystation® Accessories",
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
      ),
    );
  }
  Padding myAppBarItems() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
            onPressed: () {},
            icon: SvgPicture.asset("assets/icons/icon_menu.svg")),
        actions: [
          IconButton(
            onPressed: () {
              // This triggers the built-in Flutter search overlay
              showSearch(
                context: context,
                delegate: ProductSearchDelegate(productList: productList),
              );
            },
            icon: SvgPicture.asset("assets/icons/icon_search.svg"),
          ),
        ],
      ),
    );
  }
}