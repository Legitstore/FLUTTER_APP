import 'package:flutter/material.dart';
import 'package:plant_apps1/constants.dart';
import 'package:plant_apps1/details/components/details_screen.dart';



class RecommendedPlants extends StatelessWidget {
  const RecommendedPlants({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          RecommendedPlantCard(
            image: 'assets/images/img8.jpg',
            title: 'Samantha',
            country: 'Nigeria',
            price: 400,
            press: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen()));
            },
          ),
          RecommendedPlantCard(
            image: 'assets/images/img4.jpg',
            title: 'Samantha',
            country: 'Nigeria',
            price: 600,
            press: () {
               Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen()));
            },
          ),
          RecommendedPlantCard(
            image: 'assets/images/img2b.jpg',
            title: 'Lavender',
            country: 'Nigeria',
            price: 900,
            press: () {
               Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen()));
            },
          ),
        ],
      ),
    );
  }
}

class RecommendedPlantCard extends StatelessWidget {
  const RecommendedPlantCard({
    super.key, required this.image, required this.title, required this.country, required this.price, required this.press,
  });

  final String image, title, country;
  final int price;
  final VoidCallback press;
  

  @override
  Widget build(BuildContext context) {
    Size size =  MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.only(
        left: kDefaultPadding,
        top: kDefaultPadding /2,
        bottom: kDefaultPadding * 2.5,
      ),
      width: size.width * 0.4,
      
      child: Column(
        children: [
          ClipRRect(
            
            borderRadius: const BorderRadiusGeometry.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10)
              
            ),
            // child: Image.asset('assets/images/img4.jpg')
            child: Image.asset(image)
          ),
    
          GestureDetector(
            onTap: press,
            child: Container(
              padding: EdgeInsets.all(kDefaultPadding / 2),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 10),
                    blurRadius: 50,
                    color: kPrimaryColor.withOpacity(0.23)
                  )
                ],
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                )
              ),
                
              child: Row(
                
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '$title\n'.toUpperCase(),
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: '$country'.toUpperCase(),
                          style: TextStyle(
                            color: kPrimaryColor.withOpacity(0.5),
                          ),
                        )
                      ]
                    ),
                  ),
                  Spacer(),
                  Text(
                    '\$$price',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(color: kPrimaryColor),
                    // style: TextStyle(
                    //   color: kPrimaryColor.withOpacity(0.5),
                    // ),
                  )
                ],
              ),
            ),
          ),
          
        ],
      ),
    
    
    );
  }
}











