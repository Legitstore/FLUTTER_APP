import 'package:flutter/material.dart';
import 'package:food_delivery_app/Pages/Auth/login_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  // ? signup function 
  Future<String?> signup (String email, String password) async {
    try {
      final response = await supabase.auth.signUp(
        password: password,
        email: email,
      );
      if (response.user != null) {
        return null;
      }
      return "An unknown error occurred";
    } on AuthException catch (e){
      return "Error:$e";
    }
  }

  // ? login function 
  Future<String?> login (String email, String password) async {
    try {
      final response = await supabase.auth.signInWithPassword(
        password: password,
        email: email,
      );
      if (response.user != null) {
        return null;
      }
      return "Invalid email or password";
    } on AuthException catch (e){
      return "Error:$e";
    }
  }


  //? logout function 
  Future<void> logout(BuildContext context) async {
    try {
      await supabase.auth.signOut();
      if (!context.mounted) return;
      Navigator.of(context,).pushReplacement(MaterialPageRoute(builder: (context) => LoginScreen()));
    } catch (e) {
      print("Logout error $e");
    }
  }
}
