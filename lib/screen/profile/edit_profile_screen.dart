import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gamingshop/provider/user_provider.dart';
import 'package:provider/provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    // HIGHLIGHT: Pre-filling the field with current data
    final user = Provider.of<UserProvider>(context, listen: false);
    _nameController = TextEditingController(text: user.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profile")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Update Name")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // HIGHLIGHT: Saving changes back to Provider
                Provider.of<UserProvider>(context, listen: false).updateName(_nameController.text);
                Navigator.pop(context);
              },
              child: const Text("Save Changes"),
            )
          ],
        ),
      ),
    );
  }
}