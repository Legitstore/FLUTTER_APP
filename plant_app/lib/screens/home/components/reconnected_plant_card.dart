import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';


class ReconnectedPlantCard extends StatelessWidget {
  const ReconnectedPlantCard({
    super.key, required this.image, required this.title, required this.country, required this.price, required this.press,
  });

  // final Size size;
  final String image, title, country;
  final int price;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.only(left: kDefaultPadding, top: kDefaultPadding / 2, bottom: kDefaultPadding * 2.5),
      width: size.width * 0.4,
      child: Column(
        children: [
          // Image.asset('assets/images/shoe.jpg'),
          
          Image.asset(image),
          // Container(
          //   decoration: BoxDecoration(
          //     borderRadius: BorderRadius.only(
          //       topLeft: Radius.circular(10),
          //       topRight: Radius.circular(10),
          //     ),
          //   ),
          //   child: Image.asset(image)
          // ),

    
          GestureDetector(
            onTap: press,
            child: Container(
              padding: EdgeInsets.all(kDefaultPadding / 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                  // topLeft: Radius.circular(10),
                  // topRight: Radius.circular(10),
                ),
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 10),
                    blurRadius: 50,
                    color: kPrimaryColor.withOpacity(0.2),
                  )
                ]
              ),
              child: Row(
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '$title\n'.toUpperCase(),
                          // text: 'Samantha\n'.toUpperCase(),
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        TextSpan(
                          text: country.toUpperCase(),
                          // text: 'Russia'.toUpperCase(),
                          style: TextStyle(
                            color: kPrimaryColor.withOpacity(0.5)
                          ),
                        ),
                      ]
                    ),
                  ),
                
                  Spacer(),
                
                  Text('\$$price', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: kPrimaryColor),),
                  // Text('\$400', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: kPrimaryColor),),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

