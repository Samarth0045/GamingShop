// lib/screen/profile/order_history_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gamingshop/provider/user_provider.dart';
import 'package:provider/provider.dart';

class OrderHistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final history = Provider.of<UserProvider>(context).orderHistory;

    return Scaffold(
      appBar: AppBar(title: const Text("Order History")),
      body: history.isEmpty
          ? const Center(child: Text("No orders found."))
          : ListView.builder(
        itemCount: history.length,
        itemBuilder: (context, index) {
          final item = history[index];
          return ListTile(
            leading: Image.asset(item.imagePic, width: 40),
            title: Text(item.name),
            subtitle: Text("\$${item.price}"),
            trailing: const Icon(Icons.check_circle, color: Colors.green),
          );
        },
      ),
    );
  }
}