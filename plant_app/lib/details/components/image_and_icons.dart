import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:plant_app/constants.dart';
import 'package:plant_app/details/components/icon_card.dart';



class ImageAndIcons extends StatelessWidget {
  const ImageAndIcons({
    super.key, required this.size,
  });
  final Size size;


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.only(bottom: kDefaultPadding * 3),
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
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: SvgPicture.asset('assets/icons/arrow_left.svg'), 
                      ),
                    ),
                    Spacer(),
                    
                    IconCard(icon: 'assets/icons/Sun.svg',),
                    IconCard(icon: 'assets/icons/Send.svg',),
                    IconCard(icon: 'assets/icons/Share.svg',),
                    IconCard(icon: 'assets/icons/Stores.svg',),
            
                    //! WITH BE CONVERTED TO ICONCARD
                    // Container(
                    //   margin: EdgeInsets.symmetric(vertical: size.height * 0.03),
                    //   padding: EdgeInsets.all(kDefaultPadding / 2),
                    //   height: 62,
                    //   width: 62,
                    //   // color: kPrimaryColor,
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
                    //         color: Colors.white
                    //       ),
                    //     ]
                    //   ),
                    //   // child: SvgPicture.asset('assets/icons/Share.svg'),
                    //   child: IconButton(
                    //     onPressed: () {}, 
                    //     icon: SizedBox(
                    //       width: 30,
                    //       height: 30,
                    //       child: SvgPicture.asset(
                    //         'assets/icons/Sun.svg', 
                    //         fit: BoxFit.contain, 
                    //         color: kPrimaryColor,))
                    //   ),
                    // ),
            
            
                  ],
                ),
              )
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
                  image: AssetImage("assets/images/shoes2.jpg"),
                  fit: BoxFit.cover,
                  // alignment: Alignment.centerLeft,
                  alignment: Alignment.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}










