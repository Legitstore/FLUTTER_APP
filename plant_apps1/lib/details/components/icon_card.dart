import 'package:flutter/material.dart';
import 'package:plant_apps1/constants.dart';



class IconCard extends StatelessWidget {
  const IconCard({
    super.key, required this.icon,
  });

  final IconData icon;


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.symmetric(vertical: size.height * 0.03),
      padding: EdgeInsets.all(kDefaultPadding / 2),
      height: 62,
      width: 62,
      decoration: BoxDecoration(
        color: kBackgroundColor,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 15),
            blurRadius: 22,
            color: kPrimaryColor.withOpacity(0.22)
          ),
          BoxShadow(
            offset: Offset(-15, -15),
            blurRadius: 20,
            color: kPrimaryColor.withOpacity(0.22)
          ),
        ]
      ),
      child: Icon(icon, color: kPrimaryColor,),
      // child: Icon(MdiIcons.whiteBalanceSunny),
    );
  }
}











