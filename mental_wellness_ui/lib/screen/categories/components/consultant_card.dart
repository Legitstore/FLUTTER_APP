import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:mental_wellness_ui/constants.dart';

class ConsultantCard extends StatelessWidget {
  const ConsultantCard({
    super.key, required this.image, required this.title, required this.label,  this.isPrimary = false,
  });


  final String image, title, label;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10,),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        // color: kWhiteColor,
        color:  isPrimary ? kWhiteColor : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: kTextLightColor),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 10),
            blurRadius: 5,
            color: kPrimaryColor.withOpacity(0.1),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 40,
            // padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              // color: Colors.orange,
              // borderRadius: BorderRadius.circular(6),
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 10),
                  blurRadius: 30,
                  color: kPrimaryColor.withOpacity(0.5),
                ),
              ],
            ),
    
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                image,
                // 'assets/images/avatar2.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      // "Bobby Singer",
                      style: TextStyle(
                        color: kOffBlackColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      label,
                      // "Education",
                      style: TextStyle(
                        color: kTextColor,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                Icon(
                  MdiIcons.dotsHorizontal,
                  color: kTextLightColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}






