import 'package:flutter/material.dart';
import 'package:food_delivery_app/Pages/Auth/login_screen.dart';
// import 'package:food_delivery_app/Pages/Home/home_screen.dart';
import 'package:food_delivery_app/Screens/app_main_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized;
  await Supabase.initialize(url: "https://gkaxxxakryntgojvjlit.supabase.co", anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImdrYXh4eGFrcnludGdvanZqbGl0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQ5NDI4MTgsImV4cCI6MjA4MDUxODgxOH0.dU9fcZJqgHrLgspP2BKkj-APowg9x3AKKT_HXuYpF_E");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food App',
      home:AuthCheck(),
    );
  }
}


class AuthCheck extends StatelessWidget {
  final supabase = Supabase.instance.client;

  AuthCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: supabase.auth.onAuthStateChange,
      builder: (context, snapshot) {
        final session = snapshot.data?.session;

        if (session != null) {
          return AppMainScreen();
          // return HomeScreen();
        } else {
          return LoginScreen();
        }
      },
    );
  }
}



// class AuthCheck extends StatelessWidget {
//   final supabase = Supabase.instance.client;
//   AuthCheck({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder(
//       stream: supabase.auth.onAuthStateChange,
//       builder: (context, snapshot) {
//         final session = supabase.auth.currentSession;
//         if (session != null) {
//           return HomeScreen();
//         } else {
//           return LoginScreen();
//         }
//       },
//     );
//   }
// }
