import 'package:flutter/material.dart';
import 'package:mentalhealthapp/constants.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';




class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
      margin: EdgeInsets.only(left: kDefaultPadding, right: kDefaultPadding, top: kDefaultPadding),
      height: 50,
      decoration: BoxDecoration(
        color: kPrimaryTextColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 10),
            blurRadius: 20,
            color: kPrimaryColor,
            // color: kPrimaryColor.withOpacity(0.23)
          ),
        ],
      ),
      child: TextField(
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(
            PhosphorIconsLight.magnifyingGlass,
            color: Colors.white,
          ),
          prefixIconConstraints: BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),
          hintText: "Search",
          hintStyle: TextStyle(
            color: Colors.white,
          ),
          border: InputBorder.none
        ),
      ),
    );
  }
}







