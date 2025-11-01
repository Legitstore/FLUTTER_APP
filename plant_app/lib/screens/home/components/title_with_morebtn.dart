import 'package:flutter/material.dart';
import 'package:plant_app/constants.dart';


class TitlewithMoreBtn extends StatelessWidget {
  const TitlewithMoreBtn({
    super.key, required this.title, required this.press,
  });

  final String title;
  final Function press;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TitlewithCustomUnderline(
            text: title,
          ),
          Spacer(),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimaryColor,
              foregroundColor: kBackgroundColor,
            ),
            onPressed: () {

            }, 
            child: Text(
              'More'
            ),
          )
        ],
      ),
    );
  }
}

class TitlewithCustomUnderline extends StatelessWidget {
  const TitlewithCustomUnderline({
    super.key, required this.text,

  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      child: Stack(
        children: [                
          Padding(
            padding: const EdgeInsets.only(left: kDefaultPadding / 4),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),                  
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              margin: const EdgeInsets.only(right: kDefaultPadding / 4),
              height: 7, 
              color: kPrimaryColor.withOpacity(0.2),
            )
          ),
        ],
      ),
    );
  }
}


