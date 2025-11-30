import 'package:breaking_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';



class CustomSearch extends StatelessWidget {

  const CustomSearch({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      decoration: BoxDecoration(
        color: kLightGreyColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            blurRadius: 2,
            offset: Offset(0, 2),
            color: kWhiteColor,
          ),
        ],
      ),
      child: TextField(
        style: TextStyle(color: kBlackColor, fontSize: 12),
        decoration: InputDecoration(
          hintText: "Search",
          prefixIcon: Icon(
            PhosphorIconsRegular.magnifyingGlass,
            color: kGreyColor,
            size: 24,
          ),
          prefixIconConstraints: BoxConstraints(
            minHeight: 0,
            minWidth: 0,
          ),
          suffixIcon: Icon(
            Icons.tune,
            color: kBlackColor.withOpacity(.5),
          ),
          suffixIconConstraints: BoxConstraints(
            minHeight: 0,
            minWidth: 0,
          ),
          hintStyle: TextStyle(color: kGreyColor),
          border: InputBorder.none,
        ),
      ),
    );
  }
}



