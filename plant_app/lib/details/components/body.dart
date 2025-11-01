import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';

import 'package:plant_app/details/components/image_and_icons.dart';
import 'package:plant_app/details/components/title_and_price.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        
        children: [
          ImageAndIcons(size: size,),

          TitleAndPrice(
            title: "Angelica",
            country: 'Russia',
            price: 400,
          ),
          SizedBox(height: kDefaultPadding,),
          Row(
            children: [
              SizedBox(
                width: size.width / 2,
                height: 84,
                child: TextButton(
                  style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20)
                    )),
                    backgroundColor: kPrimaryColor,
                    // foregroundColor: kBackgroundColor,
                  ),
                  onPressed: () {}, 
                  child: Text(
                    "Buy Now",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: TextButton(
                  onPressed: () {}, 
                  child: Text(
                    'Description'
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: kDefaultPadding * 2,)


          //? CONVERTED TO TITLEANDPRICE
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
          //   child: Row(
          //     children: [
          //       RichText(
          //         text: TextSpan(
          //           children: [
          //             TextSpan(text: "Angelica\n", style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: kTextColor, fontWeight: FontWeight.bold)),
            
          //             TextSpan(text: "Russia", style: TextStyle(fontSize: 20, color: kPrimaryColor, fontWeight: FontWeight.w300)),
          //           ]
          //         ),
          //       ),
          //       Spacer(),
          //       Text(
          //         "\$400",
          //         style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: kPrimaryColor),
          //       ),
          //     ],
          //   ),
          // ),




          //! CONVERTED THIS TO IMAGEANDICON
          // Padding(
          //   padding: const EdgeInsets.only(bottom: kDefaultPadding * 3),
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
          //                     onPressed: () {
          //                       Navigator.push(context, 
          //                       MaterialPageRoute(builder: (context) => HomeScreen())
          //                       );
          //                     },
          //                     icon: SvgPicture.asset('assets/icons/arrow_left.svg'), 
          //                   ),
          //                 ),
          //                 Spacer(),
                          
          //                 IconCard(icon: 'assets/icons/Sun.svg',),
          //                 IconCard(icon: 'assets/icons/Send.svg',),
          //                 IconCard(icon: 'assets/icons/Share.svg',),
          //                 IconCard(icon: 'assets/icons/Stores.svg',),
                  
          //                 //! WITH BE CONVERTED TO ICONCARD
          //                 // Container(
          //                 //   margin: EdgeInsets.symmetric(vertical: size.height * 0.03),
          //                 //   padding: EdgeInsets.all(kDefaultPadding / 2),
          //                 //   height: 62,
          //                 //   width: 62,
          //                 //   // color: kPrimaryColor,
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
          //                 //         color: Colors.white
          //                 //       ),
          //                 //     ]
          //                 //   ),
          //                 //   // child: SvgPicture.asset('assets/icons/Share.svg'),
          //                 //   child: IconButton(
          //                 //     onPressed: () {}, 
          //                 //     icon: SizedBox(
          //                 //       width: 30,
          //                 //       height: 30,
          //                 //       child: SvgPicture.asset(
          //                 //         'assets/icons/Sun.svg', 
          //                 //         fit: BoxFit.contain, 
          //                 //         color: kPrimaryColor,))
          //                 //   ),
          //                 // ),
                  
                  
          //               ],
          //             ),
          //           )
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
          //               image: AssetImage("assets/images/shoes2.jpg"),
          //               fit: BoxFit.cover,
          //               // alignment: Alignment.centerLeft,
          //               alignment: Alignment.center,
          //             ),
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // )
        
        
        ],
      ),
    );
  }
}














