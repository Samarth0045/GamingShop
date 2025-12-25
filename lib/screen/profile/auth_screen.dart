import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/user_provider.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  // HIGHLIGHT: This boolean controls the toggle
  bool isLogin = true;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isLogin ? "Login" : "Create Account")),
      body: SingleChildScrollView( // Fixes the Bottom Overflow
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Dynamic Icon based on state
              Icon(isLogin ? Icons.lock : Icons.person_add, size: 80, color: Colors.blue),
              const SizedBox(height: 30),

              // HIGHLIGHT: Conditional Name Field (Only for Sign Up)
              if (!isLogin)
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Full Name", border: OutlineInputBorder()),
                ),
              if (!isLogin) const SizedBox(height: 15),

              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email", border: OutlineInputBorder()),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder()),
              ),
              const SizedBox(height: 30),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    final userProv = Provider.of<UserProvider>(context, listen: false);
                    if (isLogin) {
                      userProv.login(emailController.text);
                    } else {
                      userProv.register(nameController.text, emailController.text);
                    }
                  },
                  child: Text(isLogin ? "LOGIN" : "SIGN UP"),
                ),
              ),

              // HIGHLIGHT: THE TOGGLE BUTTON
              TextButton(
                onPressed: () {
                  setState(() {
                    isLogin = !isLogin; // Swaps the view
                  });
                },
                child: Text(isLogin
                    ? "Don't have an account? Sign Up"
                    : "Already have an account? Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}