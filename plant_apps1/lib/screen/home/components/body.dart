import 'package:flutter/material.dart';
import 'package:plant_apps1/constants.dart';
import 'package:plant_apps1/screen/home/components/feature_plants.dart';
import 'package:plant_apps1/screen/home/components/header_with_search_box.dart';
import 'package:plant_apps1/screen/home/components/recommended_plants.dart';
import 'package:plant_apps1/screen/home/components/title_with_more_btn.dart';


class Body extends StatelessWidget {
  // const Body({super.key});

  @override
  Widget build(BuildContext context) {
    Size size =  MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
      
          
      
          HeaderWithSearchBox(size: size),


          
          
          TitleWithMoreBtn(title: 'Recommended', press: () {},),

          RecommendedPlants(),

          TitleWithMoreBtn(title: 'Featured Plants', press: () {},),

          FeaturedPlants(),
          SizedBox(height: kDefaultPadding,)

          //*convert into FEATURED-PLANTS
          //? the sixth step inside the Body  
          // Container(
          //   margin: EdgeInsets.only(
          //     left: kDefaultPadding,
          //     top: kDefaultPadding / 2,
          //     bottom: kDefaultPadding / 2,
          //   ),
          //   width: size.width * 0.8,
          //   height: 185,
          //   // clipBehavior: Clip.hardEdge,
          //   decoration: BoxDecoration(              
          //     borderRadius: BorderRadius.circular(10),
          //     image: DecorationImage(
          //       image: AssetImage('assets/images/img2.jpg', ),
          //       fit: BoxFit.cover
          //     )
          //   ),

          // ),




          

          //*convert into RECOMMENDED-PLANTs
          //? the fifth step inside the Body  
          // SingleChildScrollView(
          //   scrollDirection: Axis.horizontal,
          //   child: Row(
          //     children: [
          //       RecommendedPlantCard(
          //         image: 'assets/images/img8.jpg',
          //         title: 'Samantha',
          //         country: 'Nigeria',
          //         price: 400,
          //         press: () {},
          //       ),
          //       RecommendedPlantCard(
          //         image: 'assets/images/img4.jpg',
          //         title: 'Samantha',
          //         country: 'Nigeria',
          //         price: 600,
          //         press: () {},
          //       ),
          //       RecommendedPlantCard(
          //         image: 'assets/images/img2b.jpg',
          //         title: 'Lavender',
          //         country: 'Nigeria',
          //         price: 900,
          //         press: () {},
          //       ),
          //     ],
          //   ),
          // ),

          




          //*convert into RECOMMENDED-PLANT-CARD
          //? the forth step inside the Body   
          // Container(
          //   margin: EdgeInsets.only(
          //     left: kDefaultPadding,
          //     top: kDefaultPadding /2,
          //     bottom: kDefaultPadding * 2.5,
          //   ),
          //   width: size.width * 0.4,

          //   child: Column(
          //     children: [
          //       ClipRRect(
          //         borderRadius: BorderRadiusGeometry.only(
          //           topLeft: Radius.circular(10),
          //           topRight: Radius.circular(10)
          //         ),
          //         child: Image.asset('assets/images/img4.jpg')
          //       ),

          //       Container(
          //         padding: EdgeInsets.all(kDefaultPadding / 2),
          //         decoration: BoxDecoration(
          //           color: Colors.white,
          //           boxShadow: [
          //             BoxShadow(
          //               offset: Offset(0, 10),
          //               blurRadius: 50,
          //               color: kPrimaryColor.withOpacity(0.23)
          //             )
          //           ],
          //           borderRadius: BorderRadius.only(
          //             bottomLeft: Radius.circular(10),
          //             bottomRight: Radius.circular(10),
          //           )
          //         ),

          //         child: Row(
                    
          //           children: [
          //             RichText(
          //               text: TextSpan(
          //                 children: [
          //                   TextSpan(
          //                     text: 'Samantha\n'.toUpperCase(),
          //                     style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
          //                   ),
          //                   TextSpan(
          //                     text: 'Nigeria'.toUpperCase(),
          //                     style: TextStyle(
          //                       color: kPrimaryColor.withOpacity(0.5),
          //                     ),
          //                   )
          //                 ]
          //               ),
          //             ),
          //             Spacer(),
          //             Text(
          //               '\$400',
          //               style: Theme.of(context).textTheme.labelLarge?.copyWith(color: kPrimaryColor),
          //               // style: TextStyle(
          //               //   color: kPrimaryColor.withOpacity(0.5),
          //               // ),
          //             )
          //           ],
          //         ),
          //       ),
                
          //     ],
          //   ),
          
          
          // ),

          

          //*convert into TITLE-WITH-CUSTOM-UNDERLINE before TITLE-WITH-MORE-BTN
          //? the third step inside the Body   
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
          //   child: Row(
          //     children: [
          //       TitleWithCustomUnderLine(text: 'Recommended',),
          //       Spacer(),
          //       TextButton(
          //         style: TextButton.styleFrom(
          //           backgroundColor: kPrimaryColor,
          //           // shape: RoundedRectangleBorder(
          //           //   borderRadius: BorderRadiusGeometry.circular(20)
          //           // )
          //         ),
          //         onPressed: () {}, 
          //         child: Text(
          //           'More',
          //           style: TextStyle(
          //             color: Colors.white
          //           ),
          //         )
          //       )
          //     ],
          //   ),
          // ),



          //*convert into TITLE-WITH-CUSTOM-UNDERLINE
          //? the second step inside the Body   

          // Container(
          //   height: 24,
          //   // color: kPrimaryColor,
          //   child: Stack(
          //     children: [
          //       Padding(
          //         padding: const EdgeInsets.only(
          //           left: kDefaultPadding / 4
          //         ),
          //         child: Text(
          //           'Recommended',
          //           style: TextStyle(
          //             fontSize: 20, fontWeight: FontWeight.bold
          //           ),
          //         ),
          //       ),
          //       Positioned(
          //         bottom: 0,
          //         left: 0,
          //         right: 0,
          //         child: Container(
          //           margin: EdgeInsets.only(right: kDefaultPadding / 4),
          //           height: 7,
          //           color: kPrimaryColor.withOpacity(0.2),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),



        
      
          //* this is the setup before converting it to HEADER-WITH-SEARCH-BOX )
          //? the first step inside the Body       
      
          // Container(
          //   height: size.height * 0.2,
          //   // color: Colors.amber,
          //   child: Stack(
          //     children: [
          //       Container(
          //         padding: EdgeInsets.only(
          //           left: kDefaultPadding,
          //           right: kDefaultPadding,
          //           bottom: 36 + kDefaultPadding
          //         ),
          //         height: size.height * 0.2 - 27,
                  
          //         // color: Colors.blue,
          //         decoration: BoxDecoration(
          //           color: kPrimaryColor,
          //           borderRadius: BorderRadius.only(
          //             bottomLeft: Radius.circular(36),
          //             bottomRight: Radius.circular(36),
          //           ),
          //           boxShadow: [
          //             BoxShadow(
          //               offset: Offset(0, 10),
          //               blurRadius: 50,
          //               color: kPrimaryColor.withOpacity(0.23),
          //             )
          //           ]
          //         ),
                  
          //         child: Row(
          //           children: [
          //             Text(
          //               'Hi EasyTech',
          //               style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)
          //             ),
          //             Spacer(),
          //             CircleAvatar(
          //               radius: 20,
          //               backgroundImage: AssetImage('assets/images/img2.jpg'),
          //             )
          //           ],
          //         ),
          //       ),
      
          //       Positioned(
          //         bottom: 0,
          //         left: 0,
          //         right: 0,
          //         child: Container(
          //           alignment: Alignment.center,
          //           margin: EdgeInsets.symmetric(horizontal: kDefaultPadding),
          //           padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
          //           height: 54,
          //           decoration: BoxDecoration(
          //             color: Colors.white,
          //             borderRadius: BorderRadius.circular(20)
          //           ),
          //           child: Row(
          //             children: [
          //               Expanded(
          //                 child: TextField(
          //                   onChanged: (value) {},
          //                   decoration: InputDecoration(
          //                     hintText: 'Search',
          //                     hintStyle: TextStyle(
          //                       color: kPrimaryColor.withOpacity(0.5),
          //                     ),
          //                     border: InputBorder.none,
          //                     // enabledBorder: InputBorder.none,
          //                     // focusedBorder: InputBorder.none,
                              
          //                   ),
          //                 ),
          //               ),
          //               IconButton(onPressed: () {}, 
          //               icon: Icon(MdiIcons.magnify, color: kPrimaryColor.withOpacity(0.5),)
          //               ),
          //             ],
          //           ),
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










