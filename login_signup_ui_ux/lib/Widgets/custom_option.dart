import 'package:flutter/material.dart';
import 'package:login_signup_ui_ux/Widgets/constants.dart';

class CustomOption extends StatelessWidget {
  final String label, title;
  final VoidCallback? press;

  
  const CustomOption({
    super.key, required this.label, required this.title, required this.press,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          label,
          style: TextStyle(color: kSecondaryColor),
        ),
        SizedBox(width: 5),
        InkWell(
          onTap: press ?? () => print("$label pressed"),
          child: Text(
            title,
            style: TextStyle(color: kPrimaryColor),
          ),
        ),
      ],
    );
  }
}
