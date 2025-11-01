import 'package:flutter/material.dart';
import 'package:plant_apps1/constants.dart';
import 'package:plant_apps1/details/components/image_and_icons.dart';
import 'package:plant_apps1/details/components/title_and_price.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
          ImageAndIcons(size: size),
          
          TitleAndPrice(title: 'Angela', country: 'Nigeria', price: 440,),


          SizedBox(height: kDefaultPadding,),
          Row(
            children: [
              SizedBox(
                width: size.width / 2,
                height: 84,
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.only(
                        topRight: Radius.circular(20)
                      )
                    )
                  ),
                  onPressed: () {}, 
                  child: Text(
                    'Buy Now',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16
                    ),
                  )
                ),
              ),
              Expanded(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 16,
                      color: kTextColor,
                    ),
                  ),
                )
              ),
            ],
          ),
          SizedBox(height: kDefaultPadding * 2,)

            //? converted into TITLE-AND-PRICE
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
          //   child: Row(
          //     children: [
          //       RichText(
          //         text: TextSpan(
          //           children: [
          //             TextSpan(
          //               text: 'Angela\n', style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: kTextColor, fontWeight: FontWeight.bold)
          //             ),
          //             TextSpan(
          //               text: 'Nigeria', style: TextStyle(fontSize: 20, color: kPrimaryColor, fontWeight: FontWeight.w300)
          //             ),
          //           ]
          //         ),
          //       ),
          //       Spacer(),
          //       Text(
          //         '\$440',
          //         style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: kPrimaryColor),
          //       ),
          //     ],
          //   ),
          // ),

          //? converted into ImageAndIcon
          // Padding(
          //   padding: const EdgeInsets.only(
          //     bottom: kDefaultPadding * 3
          //   ),
          //   child: SizedBox(
          //     height: size.height * 0.8,
          //     child: Row(
          //       children: [
          //         Expanded(
          //           child: Padding(
          //             padding: const EdgeInsets.symmetric(vertical: kDefaultPadding * 3),
          //             child: Column(
          //               children: [
          //                 Align(
          //                   alignment: Alignment.topLeft,
          //                   child: IconButton(
          //                     padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
          //                     onPressed: () {Navigator.pop(context);},
          //                     icon: Icon(PhosphorIcons.arrowLeft()),
          //                   ),
          //                 ),
          //                 Spacer(),
          //                 IconCard(icon: PhosphorIconsBold.sun,),
          //                 IconCard(icon: PhosphorIconsBold.flame,),
          //                 IconCard(icon: MdiIcons.mace,),
          //                 IconCard(icon: PhosphorIconsBold.wind,),

          //                 // ? CONVERT THIS TO ICON-CARD INSIDE DETAILS BODY
          //                 // Container(
          //                 //   margin: EdgeInsets.symmetric(vertical: size.height * 0.03),
          //                 //   padding: EdgeInsets.all(kDefaultPadding / 2),
          //                 //   height: 62,
          //                 //   width: 62,
          //                 //   decoration: BoxDecoration(
          //                 //     color: kBackgroundColor,
          //                 //     borderRadius: BorderRadius.circular(6),
          //                 //     boxShadow: [
          //                 //       BoxShadow(
          //                 //         offset: Offset(0, 15),
          //                 //         blurRadius: 22,
          //                 //         color: kPrimaryColor.withOpacity(0.22)
          //                 //       ),
          //                 //       BoxShadow(
          //                 //         offset: Offset(-15, -15),
          //                 //         blurRadius: 20,
          //                 //         color: kPrimaryColor.withOpacity(0.22)
          //                 //       ),
          //                 //     ]
          //                 //   ),
          //                 //   child: Icon(PhosphorIconsBold.sun, color: kPrimaryColor,),
          //                 //   // child: Icon(MdiIcons.whiteBalanceSunny),
          //                 // ),

          //               ],
          //             ),
          //           ),
          //         ),

          //         Container(
          //           height: size.height * 0.8,
          //           width: size.width * 0.75,
          //           decoration: BoxDecoration(
          //             borderRadius: BorderRadius.only(
          //               topLeft: Radius.circular(63),
          //               bottomLeft: Radius.circular(63)
          //             ),
          //             boxShadow: [
          //               BoxShadow(
          //                 offset: Offset(0, 10),
          //                 blurRadius: 60,
          //                 color: kPrimaryColor.withOpacity(0.29)
          //               )
          //             ],
          //             image: DecorationImage(
          //               alignment: Alignment.centerLeft,
          //               fit: BoxFit.cover,
          //               image: AssetImage('assets/images/img6.jpg'),
          //             ),
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}











