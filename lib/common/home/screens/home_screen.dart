import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Welcome to Home Screen"),
            const SizedBox(height: 12),
            // - Add a logout button that navigates back to the login screen.
            OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Logout'))
          ],
        ),
      ),
    );
  }
}
