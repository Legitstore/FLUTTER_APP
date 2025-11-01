import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';


class FeaturePlants extends StatelessWidget {
  const FeaturePlants({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          FeaturePlantCard(
            image:  'assets/images/shoes2.jpg', press: () {}
          ),
          FeaturePlantCard(
            image:  'assets/images/shoe.jpg', press: () {}
          ),
        ],
      ),
    );
  }
}

class FeaturePlantCard extends StatelessWidget {
  const FeaturePlantCard({
    super.key, required this.image, required this.press,
  });

  final String image;
  final VoidCallback press;

  
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: press,
      child: Container(
        margin: EdgeInsets.only(
          left: kDefaultPadding, 
          top: kDefaultPadding / 2, 
          bottom: kDefaultPadding / 2,
        ),
        width: size.width * 0.8,
        height: 185,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            // image: AssetImage('assets/images/shoe.jpg'),
            // image: AssetImage('assets/images/shoes2.jpg'),
            image: AssetImage(image),
            fit: BoxFit.cover,
          ),              
        ),
      ),
    );
  }
}

