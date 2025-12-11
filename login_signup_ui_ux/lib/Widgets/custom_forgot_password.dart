

import 'package:flutter/material.dart';
import 'package:login_signup_ui_ux/Widgets/constants.dart';

class CustomForgotPassword extends StatelessWidget {
  const CustomForgotPassword({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        InkWell(
          onTap: () {
            print("Forgot Password button was clicked");
          },
          child: Text(
            "Forgot Password?",
            style: TextStyle(color: kPrimaryColor),
          ),
        ),
      ],
    );
  }
}


