import 'package:flutter/material.dart';
import 'package:login_signup_ui_ux/Screens/signup_screen.dart';
import 'package:login_signup_ui_ux/Widgets/constants.dart';
import 'package:login_signup_ui_ux/Widgets/custom_buttom.dart';
import 'package:login_signup_ui_ux/Widgets/custom_forgot_password.dart';
import 'package:login_signup_ui_ux/Widgets/custom_input_field.dart';
import 'package:login_signup_ui_ux/Widgets/custom_option.dart';
import 'package:login_signup_ui_ux/Widgets/fancy_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  // class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  // late AnimationController _controller;
  // late Animation<double> _fadeAnim;

  // @override
  // void initState() {
  //   super.initState();
  //   _controller = AnimationController(vsync: this, duration: Duration(seconds: 1));
  //   _fadeAnim = Tween<double>(begin: 0, end: 1).animate(_controller);
  //   _controller.forward();
  // }

  late AnimationController _controller;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    // Slide from bottom to top
    _slideAnim =
        Tween<Offset>(
          // begin: Offset(0, 1), // start below the screen
          // end: Offset(0, 0), // end at normal position
          begin: Offset(-1, 0), // start fully left
          end: Offset(0, 0), // end at original position
        ).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Curves.easeOut, // smooth motion
          ),
        );

    _controller.forward();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: SafeArea(
        child: SizedBox(
          height: size.height,
          
          child: SlideTransition(
            position: _slideAnim,
            // child: FadeTransition(
            //   opacity: _fadeAnim,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: kDefaultPadding),

                  // Header image
                  Padding(
                    padding: const EdgeInsets.only(
                      left: kDefaultPadding,
                      right: kDefaultPadding,
                    ),
                    child: FancyHeader(imgPath: "assets/images/login-img.png"),
                  ),

                  // Form fields
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: kDefaultPadding,
                      vertical: kPadding15,
                    ),
                    child: Form(
                      child: Column(
                        children: [
                          const SizedBox(height: kPadding15),
                          CustomInputField(controller: email, label: "Email"),

                          const SizedBox(height: kPadding15),
                          CustomInputField(
                            controller: password,
                            label: "Password",
                            icon: Icons.visibility_off,
                            isPassword: true,
                          ),

                          const SizedBox(height: 5),

                          // Forgot password
                          CustomForgotPassword(),

                          const SizedBox(height: kPadding15),
                          CustomButton(label: "Login", press: () {}),

                          const SizedBox(height: 5),

                          CustomOption(
                            label: "Don't have an account?",
                            title: "Signup",
                            press: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SignupScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
