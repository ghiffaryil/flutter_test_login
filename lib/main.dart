import 'package:flutter/material.dart';
import 'package:test_login/datasource/login.dart';
import 'package:test_login/view/homepage.dart';
import 'package:test_login/view/product/view_list_product.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Test',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
      routes: {
        '/homepage': (context) => const NewHomePage(),
        '/listProduct': (context) => const ListProductPage(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  String username = '';
  String password = '';

  void login() {
    // LOADING
    // 1. Show the loading dialog FIRST
    showDialog(
      context: context,
      barrierDismissible:
          false, // This prevents the user from tapping outside to close it
      builder: (BuildContext context) {
        return Dialog(
          child: SizedBox(
            height: 300,
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                Text("Logging in...", style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        );
      },
    );

    fetchLogin(usernameController.text, passwordController.text)
        .then((loginData) {
          setState(() {
            username = loginData.username;
          });
          showDialog(
            // ignore: use_build_context_synchronously
            context: context,
            builder:
                (context) => AlertDialog(
                  title: const Text('Login Successful'),
                  content: Text('Welcome, $username!'),
                  actions: [
                    TextButton(
                      onPressed:
                          () => Navigator.pushNamed(context, '/homepage'),
                      child: const Text('OK'),
                    ),
                  ],
                ),
          );
        })
        .catchError((error) {
          // Handle errors here
          Navigator.pop(context);
          showDialog(
            context: context,
            builder:
                (context) => AlertDialog(
                  title: const Text('Login Failed'),
                  content:
                      usernameController.text.isEmpty ||
                              passwordController.text.isEmpty
                          ? const Text(
                            'Please enter both username and password.',
                          )
                          : Text('Error: $error'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
          );
          print('Login failed: $error');
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white, title: Text('LOGIN PAGE')),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('LOGIN PAGE', style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Username',
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Password',
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: login, child: const Text('Login')),
          ],
        ),
      ),
    );
  }
}
