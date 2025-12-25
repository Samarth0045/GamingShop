import 'package:flutter/material.dart';
import 'package:gamingshop/constants.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyBottomNavigationBar extends StatelessWidget {
  // NEW: Add these to receive data from the MainScreen
  final int selectedIndex;
  final Function(int) onTap;

  const MyBottomNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 60,
        margin: const EdgeInsets.only(left: 28, right: 28, bottom: 10), // Added bottom margin
        decoration: BoxDecoration(
          color: const Color.fromARGB(17, 0, 0, 0),
          borderRadius: BorderRadius.circular(36),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // 1. Home Item
            navItem("assets/icons/icon_home.svg", 0),
            // 2. Favorite Item
            navItem("assets/icons/icon_heart.svg", 1),
            // 3. Cart Item
            navItem("assets/icons/icon_cart.svg", 2),
            // 4. User Item
            navItem("assets/icons/icon_user.svg", 3),
          ],
        ),
      ),
    );
  }

  // Reusable widget for each button
  Widget navItem(String iconPath, int index) {
    bool isActive = selectedIndex == index; // Check if this item is selected

    return GestureDetector(
      onTap: () => onTap(index), // Tells the parent which index was clicked
      child: Column(
        children: [
          // The orange indicator line
          Container(
            width: 30,
            height: 3,
            color: isActive ? kSecondaryColor : Colors.transparent, // Only show if active
          ),
          const Spacer(),
          SvgPicture.asset(
            iconPath,
            // Change color if active (Optional, depending on your SVGs)
            colorFilter: ColorFilter.mode(
                isActive ? kSecondaryColor : Colors.grey,
                BlendMode.srcIn
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}