// lib/app/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "User Profile",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.go('/app/settings');
              },
              child: const Text("Go to Settings"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                context.pop(); // back to home
              },
              child: const Text("Back to Home"),
            ),
          ],
        ),
      ),
    );
  }
}
