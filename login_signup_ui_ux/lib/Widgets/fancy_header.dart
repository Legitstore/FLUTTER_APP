
import 'package:flutter/material.dart';

class FancyHeader extends StatelessWidget {
  final String imgPath;
  const FancyHeader({
    super.key, required this.imgPath,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      width: double.infinity,
      child: Image.asset(
        imgPath,
        fit: BoxFit.cover,
        height: 220,
      ),
    );
  }
}
