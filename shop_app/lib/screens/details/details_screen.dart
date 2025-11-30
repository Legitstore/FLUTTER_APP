import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:shop_app/constants.dart';
import 'package:shop_app/models/Product.dart';
import 'package:shop_app/screens/details/body.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: product.color,
      appBar: buildAppBar(context),
      body: Body(product: product,),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: product.color,
      elevation: 0,
      leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        }, 
        icon: Icon(MdiIcons.arrowLeft, color: Colors.white,),
      ),
      actions: [
        IconButton(
          onPressed: () {}, 
          icon: SvgPicture.asset('assets/icons/Search.svg', )
        ),
        IconButton(
          onPressed: () {}, 
          icon: Icon(MdiIcons.cart, color: Colors.white,)
        ),
        SizedBox(width: kDefaultPadding / 2,)
      ],
    );
  }
}












































