import 'package:e_commerce_app/Services/auth_service.dart';
import 'package:e_commerce_app/Views/login_screen.dart';
import 'package:flutter/material.dart';

AuthService _authService = AuthService();


class UserAppFirstScreen extends StatefulWidget {
  const UserAppFirstScreen({super.key});

  @override
  State<UserAppFirstScreen> createState() => _UserAppFirstScreenState();
}

class _UserAppFirstScreenState extends State<UserAppFirstScreen> {
  @override
  Widget build(BuildContext context) {
     return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("User App")),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome User!"),
            ElevatedButton(
              onPressed: () {
                _authService.signOut();
                print("SignOut Successfully");
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              child: Text("SignOut"),
            ),
          ],
        ),
      ),
    );
  
  }
}