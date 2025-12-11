import 'package:flutter/material.dart';
import 'package:food_delivery_app/Pages/Auth/login_screen.dart';
import 'package:food_delivery_app/Services/auth_service.dart';
import 'package:food_delivery_app/Widgets/my_button.dart';
import 'package:food_delivery_app/Widgets/snack_bar.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // after declaring the function to handle login/ signup then you add this
  final AuthService _authService = AuthService();
  bool isLoading = false;
  bool isPasswordHidden = true;

  void _signUp() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    // validate email format before login
    if (!email.contains(".com")) {
      showSnackBar(context, "Invalid email. It must contain .com");
      return;
    }

    setState(() {
      isLoading = true;
    });

    final result = await _authService.signup(email, password);
    if (result == null) {
      // success case
      setState(() {
        isLoading = false;
      });
      showSnackBar(context, "Signup successful! Now Login to continue");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    } else {
      setState(() {
        isLoading = false;
      });
      showSnackBar(context, "Signup Failed: $result");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            SizedBox(
              height: 200,
              child: Image.asset("assets/images/land.jpg", fit: BoxFit.cover),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),

                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isPasswordHidden = !isPasswordHidden;
                    });
                  },
                  icon: Icon(
                    isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
              obscureText: isPasswordHidden,
            ),

            const SizedBox(height: 15),
            isLoading
                ? Center(child: CircularProgressIndicator())
                : SizedBox(
                    width: double.maxFinite,
                    child: MyButton(onTap: _signUp, buttonText: "Signup"),
                  ),

            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Already have an account?",

                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(width: 5),

                InkWell(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child: Text(
                    "Login here",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.blueAccent,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
