import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String message = "";

  void login() {
    if (emailController.text == "test@example.com" &&
        passwordController.text == "123456") {
      setState(() => message = "Login Berhasil");
    } else {
      setState(() => message = "Login Gagal");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(key: const Key("emailField"), controller: emailController),
          TextField(
            key: const Key("passwordField"),
            controller: passwordController,
            obscureText: true,
          ),
          ElevatedButton(
            key: const Key("loginButton"),
            onPressed: login,
            child: const Text("Login"),
          ),
          Text(message, key: const Key("message")),
        ],
      ),
    );
  }
}
