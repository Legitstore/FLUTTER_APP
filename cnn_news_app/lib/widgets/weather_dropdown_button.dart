import 'package:cnn_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';



class WeatherDropdownButton extends StatefulWidget {
  const WeatherDropdownButton({super.key});

  @override
  _WeatherDropdownButtonState createState() => _WeatherDropdownButtonState();
}

class _WeatherDropdownButtonState extends State<WeatherDropdownButton> {
  String selectedTemp = "55°F";

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        setState(() {
          selectedTemp = value;
        });
      },
      offset: Offset(0, 40),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      
      itemBuilder: (context) => [
        PopupMenuItem(value: "55°F", child: Text("55°F")),
        PopupMenuItem(value: "60°F", child: Text("60°F")),
        PopupMenuItem(value: "65°F", child: Text("65°F")),
      ],
      child: Container(
        margin: EdgeInsets.only(right: 12),
        padding: EdgeInsets.symmetric(horizontal: kPadding10, vertical: 8),
        decoration: BoxDecoration(
          // color: Color(0xFFF5F5F0), // Off-white
          color: kOffWhiteColor,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(MdiIcons.whiteBalanceSunny, color: Colors.orange, size: 20),
            SizedBox(width: 6),
            Text(
              selectedTemp,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: kBlackColor,
              ),
            ),
            SizedBox(width: 2),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: kBlackColor.withOpacity(.5), size: 20
            ),
          ],
        ),
      ),
    );
  }
}
