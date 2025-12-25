import 'package:flutter/material.dart';
import 'package:gamingshop/screen/profile/auth_screen.dart';
import 'package:gamingshop/screen/profile/order_history_screen.dart';
import 'package:provider/provider.dart';
import '../../provider/user_provider.dart';
import 'edit_profile_screen.dart'; // Create this file next
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // HIGHLIGHT: Listening to UserProvider for real-time changes
    final user = Provider.of<UserProvider>(context);

    if (!user.isLoggedIn) {
      return const AuthScreen(); // We will create this file below
    }
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            const SizedBox(height: 10),

            // HIGHLIGHT: Dynamic Name/Email display
            Text(user.name ?? "Guest User",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(user.email ?? "Please login to see details"),

            const SizedBox(height: 20),

            // HIGHLIGHT: Conditional Button Logic
            SizedBox(
              width: 200,
              child: user.isLoggedIn
                  ? ElevatedButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (context) => EditProfileScreen())),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: const Text("Edit Profile", style: TextStyle(color: Colors.white)),
              )
                  : ElevatedButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (context) => LoginScreen())),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text("Login", style: TextStyle(color: Colors.white)),
              ),
            ),

            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text("Order History"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => OrderHistoryScreen()),
                );
              },
            ),

            // HIGHLIGHT: Logout only shows if logged in
            if (user.isLoggedIn)
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text("Logout", style: TextStyle(color: Colors.red)),
                onTap: () => user.logout(),
              ),
          ],
        ),
      ),
    );
  }
}