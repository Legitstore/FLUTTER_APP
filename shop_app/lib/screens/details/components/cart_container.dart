import 'package:flutter/material.dart';
import 'package:shop_app/constants.dart';

class CartContainer extends StatefulWidget {
  const CartContainer({super.key});

  @override
  State<CartContainer> createState() => _CartContainerState();
}

class _CartContainerState extends State<CartContainer> {
  int numOfItems = 1;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        buildOutlineButton(
          icon: Icons.remove,
          press: () {
            setState(() {
              // numOfItems--;
              if (numOfItems > 1) {
                numOfItems--;
              }
            });
          },
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
          child: Text(
            // '01',
            numOfItems.toString().padLeft(2, "0"),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        buildOutlineButton(
            icon: Icons.add,
            press: () {
              setState(() {
                numOfItems++;
              });
            })
      ],
    );
  }

  // SizedBox buildOutlineButton(IconData icon, VoidCallback press) {

  SizedBox buildOutlineButton({
    required IconData icon,
    required VoidCallback press,
    }) {
    return SizedBox(
      width: 40,
      height: 32,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(13)),
        ),
        onPressed: press,
        child: Icon(icon),
      ),
    );
  }
}






