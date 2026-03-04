import 'package:flutter/material.dart';

class NewHomePage extends StatefulWidget {
  const NewHomePage({super.key});

  @override
  State<NewHomePage> createState() => _NewHomePageState();
}

void logout(BuildContext context) {
  // Implement your logout logic here
  showAboutDialog(context: context, children: [Text('Logout successful!')]);
  Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
}

class _NewHomePageState extends State<NewHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Center(child: Text('NewHomePage')),
            const SizedBox(height: 20),
            const Text('Welcome to the NewHomePage!'),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => logout(context),
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
