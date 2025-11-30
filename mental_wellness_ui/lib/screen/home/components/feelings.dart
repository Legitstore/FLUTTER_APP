import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:mental_wellness_ui/constants.dart';

class HowYouFeel extends StatelessWidget {
  const HowYouFeel({
    super.key, required this.label, required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
    
          IconButton(
            onPressed: (){}, 
            icon: Icon(MdiIcons.dotsHorizontal, color: color,)
          ),
        ],
      ),
    );
  }
}

















