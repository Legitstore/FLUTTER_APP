import 'package:flutter/material.dart';
import 'package:login_signup_ui_ux/Screens/login_screen.dart';
import 'package:login_signup_ui_ux/Widgets/constants.dart';
import 'package:login_signup_ui_ux/Widgets/custom_buttom.dart';
import 'package:login_signup_ui_ux/Widgets/custom_input_field.dart';
import 'package:login_signup_ui_ux/Widgets/custom_option.dart';
import 'package:login_signup_ui_ux/Widgets/fancy_header.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>
    with SingleTickerProviderStateMixin {
  // class _SignupScreenState extends State<SignupScreen> {

  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  bool agree = false;

  // late AnimationController _controller;
  // late Animation<double> _fadeAnim;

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
          end: Offset(0, 0),    // end at original position
        ).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Curves.easeOut, // smooth motion
          ),
        );

    _controller.forward();
  }

  // @override
  // void initState() {
  //   super.initState();
  //   _controller = AnimationController(
  //     vsync: this,
  //     duration: Duration(seconds: 1),
  //   );
  //   _fadeAnim = Tween<double>(begin: 0, end: 1).animate(_controller);
  //   _controller.forward();
  // }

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
            // opacity: _fadeAnim,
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
                    child: FancyHeader(imgPath: "assets/images/signup.png"),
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
                          CustomInputField(
                            controller: name,
                            label: "Full Name",
                          ),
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

                          // Terms checkbox
                          Row(
                            children: [
                              Transform.scale(
                                scale: 0.8,
                                child: Checkbox(
                                  
                                  value: agree,
                                  onChanged: (value) {
                                    setState(() {
                                      agree = value!;
                                    });
                                  },
                                  activeColor: kPrimaryColor,
                                  checkColor: kWhiteColor,
                                  side: BorderSide(
                                    width: 1.0,
                                    color: kDarkColor,                                          
                                  ),
                                  
                                ),
                              ),
                              const Text("I agree to the "),
                              InkWell(
                                onTap: () {
                                  // navigate to terms page
                                },
                                child: Text(
                                  "Terms & condition",
                                  style: TextStyle(
                                    color: kPrimaryColor,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: kPadding15),

                          // Register button
                          CustomButton(label: "Register", press: () {}),

                          const SizedBox(height: 5),

                          // Login option
                          CustomOption(
                            label: "Already have an account?",
                            title: "Login",
                            press: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: kPadding15),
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
