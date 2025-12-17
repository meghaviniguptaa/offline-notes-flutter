import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'notes_screen.dart';

class LoginScreen extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Column(
        children: [
          TextField(controller: emailController),
          TextField(controller: passwordController, obscureText: true),
          ElevatedButton(
            child: Text('Login'),
            onPressed: () async {
              await AuthService().login(
                emailController.text,
                passwordController.text,
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => NotesScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
