import 'package:flutter/material.dart';
import 'package:login_signup_ui_ux/Widgets/constants.dart';


class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback? press;

  const CustomButton({
    super.key,
    required this.label,
    this.press,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            vertical: kPadding15,
          ),
          backgroundColor: kSecondaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6)
          )
        ),
        onPressed: press,
        child: Text(
          label,
          style: const TextStyle(
            color: kWhiteColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
