import 'package:flutter/material.dart';
import 'package:plant_app/details/components/details_screen.dart';
// import 'package:plant_app/constants.dart';
import 'package:plant_app/screens/home/components/reconnected_plant_card.dart';



class RecommendsPlant extends StatelessWidget {
  const RecommendsPlant({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ReconnectedPlantCard(
            image: 'assets/images/shoe.jpg',
            title: 'Samantha', 
            country: 'Russia', 
            price: 400,
            press: () {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => 
                  DetailsScreen()
                )
              );
            },
          ),
          ReconnectedPlantCard(
            image: 'assets/images/shoes2.jpg',
            title: 'ADIDAS', 
            country: 'Nigeria', 
            price: 600,
            press: () {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => 
                  DetailsScreen()
                )
              );
            },
          ),
          ReconnectedPlantCard(
            
            image: 'assets/images/shoe.jpg',
            title: 'Samantha', 
            country: 'Russia', 
            price: 400,
            press: () {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => 
                  DetailsScreen()
                )
              );
            },
          ),
        ],
      ),
    );
  }
}

// class RecommendsPlant extends StatelessWidget {
//   const RecommendsPlant({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: Row(
//         children: [
//           ReconnectedPlantCard(
//             image: 'assets/images/shoe.jpg',
//             title: 'Samantha', 
//             country: 'Russia', 
//             price: 400,
//             press: () {},
//           ),
//           ReconnectedPlantCard(
//             image: 'assets/images/shoes2.jpg',
//             title: 'ADIDAS', 
//             country: 'Nigeria', 
//             price: 600,
//             press: () {},
//           ),
//           ReconnectedPlantCard(
            
//             image: 'assets/images/shoe.jpg',
//             title: 'Samantha', 
//             country: 'Russia', 
//             price: 400,
//             press: () {},
//           ),
//         ],
//       ),
//     );
//   }
// }

