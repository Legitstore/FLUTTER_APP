import 'package:flutter/material.dart';
import 'package:mental_wellness_ui/constants.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
        alignment: Alignment.center,
        height: 50,
        decoration: BoxDecoration(
          color: kPrimaryTextColor,
          borderRadius: BorderRadius.circular(10)
        ),
    
        child: TextField(
          style: TextStyle(color: kWhiteColor),
          decoration: InputDecoration(
            hintText: "Search",
            prefixIcon: Icon(
              PhosphorIconsLight.magnifyingGlass,
              color: kWhiteColor,
              size: 24,
            ),
            prefixIconConstraints: BoxConstraints(
              minWidth: 0,
              minHeight: 0,
            ),
            hintStyle: TextStyle(
              color: kWhiteColor,
              fontSize: 16
            ),
            border: InputBorder.none
          ),
        ),
      ),
    );
  }
}


















