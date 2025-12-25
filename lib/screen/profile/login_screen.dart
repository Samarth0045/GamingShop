// login_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold( // 1. Wrap with Scaffold to fix "No Material widget" error
      appBar: AppBar(title: const Text("Login to your Account")),
      body: SingleChildScrollView( // 2. Wrap with this to fix "Bottom Overflow"
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 50),
              const Icon(Icons.lock, size: 100),
              const SizedBox(height: 50),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () { /* Your login logic */ },
                child: const Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}