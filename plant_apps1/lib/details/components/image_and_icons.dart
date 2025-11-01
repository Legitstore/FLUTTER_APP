import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:plant_apps1/constants.dart';
import 'package:plant_apps1/details/components/icon_card.dart';


class ImageAndIcons extends StatelessWidget {
  const ImageAndIcons({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: kDefaultPadding * 3
      ),
      child: SizedBox(
        height: size.height * 0.8,
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: kDefaultPadding * 3),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
                        onPressed: () {Navigator.pop(context);}, 
                        icon: Icon(PhosphorIcons.arrowLeft()),
                      ),
                    ),
                    Spacer(),
                    IconCard(icon: PhosphorIconsBold.sun,),
                    IconCard(icon: PhosphorIconsBold.flame,),
                    IconCard(icon: MdiIcons.mace,),
                    IconCard(icon: PhosphorIconsBold.wind,),
            
            
                    // ? CONVERT THIS TO ICON-CARD INSIDE DETAILS BODY
                    // Container(
                    //   margin: EdgeInsets.symmetric(vertical: size.height * 0.03),
                    //   padding: EdgeInsets.all(kDefaultPadding / 2),
                    //   height: 62,
                    //   width: 62,
                    //   decoration: BoxDecoration(
                    //     color: kBackgroundColor,
                    //     borderRadius: BorderRadius.circular(6),
                    //     boxShadow: [
                    //       BoxShadow(
                    //         offset: Offset(0, 15),
                    //         blurRadius: 22,
                    //         color: kPrimaryColor.withOpacity(0.22)
                    //       ),
                    //       BoxShadow(
                    //         offset: Offset(-15, -15),
                    //         blurRadius: 20,
                    //         color: kPrimaryColor.withOpacity(0.22)
                    //       ),
                    //     ]
                    //   ),
                    //   child: Icon(PhosphorIconsBold.sun, color: kPrimaryColor,),
                    //   // child: Icon(MdiIcons.whiteBalanceSunny),
                    // ),
                 
                 
                  ],
                ),
              ),
            ),
        
            Container(
              height: size.height * 0.8,
              width: size.width * 0.75,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(63),
                  bottomLeft: Radius.circular(63)
                ),
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 10),
                    blurRadius: 60,
                    color: kPrimaryColor.withOpacity(0.29)
                  )
                ],                
                image: DecorationImage(
                  alignment: Alignment.centerLeft,
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/img6.jpg'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}









