// lib/app/home_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Welcome Home!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.go('/app/profile');
              },
              child: const Text("Go to Profile"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                AuthService.logout(); // reset login
                context.go('/auth/login'); // logout
              },
              child: const Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
