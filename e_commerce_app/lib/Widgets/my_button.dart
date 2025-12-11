import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final VoidCallback onTapped;
  final String buttonText;
  final Color? color;

  const MyButton({super.key, required this.onTapped, required this.buttonText, this.color = Colors.blueAccent});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: 24, vertical: 12
        ),
        backgroundColor: color!,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
        )
      ),
      onPressed: onTapped,
      child: Text(
        buttonText,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white
        ),
      ),
    );
  }
}