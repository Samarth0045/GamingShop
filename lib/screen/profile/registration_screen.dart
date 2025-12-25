import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gamingshop/provider/user_provider.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          TextField(controller: nameController, decoration: const InputDecoration(labelText: "Full Name")),
          TextField(controller: emailController, decoration: const InputDecoration(labelText: "Email")),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // Save to Provider
              Provider.of<
                  UserProvider>(context, listen: false)
                  .setUser(nameController.text, emailController.text);
            },
            child: const Text("Create Profile"),
          )
        ],
      ),
    );
  }
}