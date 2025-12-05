// ---------------------------------------------------------------
// FILE: lib/widgets/fancy_header.dart
// ---------------------------------------------------------------
import 'package:flutter/material.dart';

class FancyHeader extends StatelessWidget {
  final String imgPath;
  const FancyHeader({super.key, required this.imgPath});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 800),
          curve: Curves.easeOutBack,
          child: Image.asset(imgPath, height: 200),
        ),
      ],
    );
  }
}
