import 'package:flutter/material.dart';
import 'package:login_signup_ui_ux/Widgets/constants.dart';

class CustomInputField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final IconData? icon;
  final bool isPassword;

  const CustomInputField({
    super.key,
    required this.controller,
    required this.label,
    this.icon,
    this.isPassword = false,
  });

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  bool hidePass = true;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: widget.isPassword ? hidePass : false,
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: TextStyle(color: kDarkColor, fontSize: 16),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: kDarkColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: kSecondaryColor, width: 1),
        ),

        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(hidePass ? Icons.visibility_off : Icons.visibility),
                onPressed: () => setState(() => hidePass = !hidePass),
              )
            : null,
      ),
    );
  }
}
