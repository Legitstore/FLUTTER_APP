import 'package:flutter/material.dart';
import 'package:plant_apps1/constants.dart';


class FeaturedPlants extends StatelessWidget {
  const FeaturedPlants({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          FeaturedPlantCard(
            image: 'assets/images/img12.jpg',
            press: () {},
          ),
          FeaturedPlantCard(
            image: 'assets/images/img13.jpg',
            press: () {},
          ),
        ],
      ),
      
    // SingleChildScrollView(
    //   scrollDirection: Axis.horizontal,
    //   child: Row(
    //     children: [
    //       FeaturedPlantCard(
    //         image: 'assets/images/img2.jpg',
    //         press: () {},
    //       ),
    //       FeaturedPlantCard(
    //         image: 'assets/images/img1.jpg',
    //         press: () {},
    //       ),
    //     ],
    //   ),
    );
  }
}

class FeaturedPlantCard extends StatelessWidget {
  const FeaturedPlantCard({
    super.key, required this.image, required this.press,
  });

  final String image;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    Size size =  MediaQuery.of(context).size;
    return GestureDetector(
      onTap: press,
      child: Container(
        margin: EdgeInsets.only(
          left: kDefaultPadding,
          top: kDefaultPadding / 2,
          bottom: kDefaultPadding / 2,
        ),
        width: size.width * 0.8,
        height: 200,
        // clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(              
          borderRadius: BorderRadius.circular(10),
          
          image: DecorationImage(
            // image: AssetImage('assets/images/img2.jpg'),
            // alignment: Alignment.bottomCenter,
            image: AssetImage(image),
            fit: BoxFit.cover
          )
        ),
      
      ),
    );
  }
}











