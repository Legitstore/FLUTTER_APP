import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';
import 'package:plant_app/screens/home/components/feature_plants.dart';
import 'package:plant_app/screens/home/components/header_with_search_box.dart';
import 'package:plant_app/screens/home/components/recommends_plant.dart';
import 'package:plant_app/screens/home/components/title_with_morebtn.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    // it will provide us total height and width of our screen
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
          HeaderWithSearchBox(size: size),
          TitlewithMoreBtn(title: 'Recommanded', press: () {}),

          //it will cover 40% of our total
          RecommendsPlant(),
          TitlewithMoreBtn(title: 'Featured Plants', press: () {}),


          // this ClipRRect stands as container but it help to make the img border curve 
          // FeaturePlantCard(image:  'assets/images/shoes2.jpg', press: () {}),
          // ? firstly we convert FeaturePlantCard into Row and then SingleChildScrollView and now converting SingleChildScrollView into  extract widget FeaturePlants
          FeaturePlants(),
          SizedBox(height: kDefaultPadding,)

          // ClipRRect(
          //   borderRadius: BorderRadius.circular(10),
          //   child: Container(
          //     width: size.width * 0.8,
          //     height: 185,
          //     decoration: const BoxDecoration(
          //       image: DecorationImage(
          //         image: AssetImage('assets/images/shoes2.jpg'),
          //         fit: BoxFit.cover,
          //       ),
          //     ),
          //   ),
          // )






        

          //the main one but have to covert it to widget and rename it RECONNECT CARD
          // Container(
          //   margin: EdgeInsets.only(left: kDefaultPadding, top: kDefaultPadding / 2, bottom: kDefaultPadding * 2.5),
          //   width: size.width * 0.4,
          //   child: Column(
          //     children: [
          //       Image.asset('assets/images/shoe.jpg'),

          //       Container(
          //         padding: EdgeInsets.all(kDefaultPadding / 2),
          //         decoration: BoxDecoration(
          //           color: Colors.white,
          //           borderRadius: BorderRadius.only(
          //             bottomLeft: Radius.circular(10),
          //             bottomRight: Radius.circular(10),
          //             topLeft: Radius.circular(10),
          //             topRight: Radius.circular(10),
          //           ),
          //           boxShadow: [
          //             BoxShadow(
          //               offset: Offset(0, 10),
          //               blurRadius: 50,
          //               color: kPrimaryColor.withOpacity(0.2),
          //             )
          //           ]
          //         ),
          //         child: Row(
          //           children: [
          //             RichText(
          //               text: TextSpan(
          //                 children: [
          //                   TextSpan(
          //                     text: 'Samantha\n'.toUpperCase(),
          //                     style: Theme.of(context).textTheme.labelLarge,
          //                   ),
          //                   TextSpan(
          //                     text: 'Russia'.toUpperCase(),
          //                     style: TextStyle(
          //                       color: kPrimaryColor.withOpacity(0.5)
          //                     ),
          //                   ),
          //                 ]
          //               ),
          //             ),

          //             Spacer(),

          //             Text('\$400', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: kPrimaryColor),),
          //           ],
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
        
        
        ],
      ),
    );
  }
}







