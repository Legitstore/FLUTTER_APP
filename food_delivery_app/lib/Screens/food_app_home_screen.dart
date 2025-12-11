import 'package:flutter/material.dart';
import 'package:food_delivery_app/Widgets/constants.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class FoodAppHomeScreen extends StatefulWidget {
  const FoodAppHomeScreen({super.key});

  @override
  State<FoodAppHomeScreen> createState() => _FoodAppHomeScreenState();
}

class _FoodAppHomeScreenState extends State<FoodAppHomeScreen> {
  late Future<List<CategoryModel>> futureCategories = fetchCategories();
  Future<List<CategoryModel>> futureCategories() async {
    return [];
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBarParts(),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppBanners(),
                SizedBox(height: 25,),
                Text("Categories", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              ],
            ),
          ),

          _buildCategoryList(),
        ],
      ),
    );
  }


  Widget _buildCategoryList() {
    return SizedBox();
  }






  AppBar appBarParts() {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      actions: [
        SizedBox(width: 25),
        Container(
          height: 45,
          width: 45,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: grey1,
            borderRadius: BorderRadius.circular(10),
          ),
          // child: Image.asset(''),
          child: Icon(PhosphorIcons.circlesThreePlus()),
        ),
        Spacer(),
        Row(
          children: [
            Icon(Icons.location_on_outlined, size: 18, color: red),
            SizedBox(width: 5),
            Text(
              "EasyTech NG",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(width: 5),
            Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: orange),
          ],
        ),
        Spacer(),
        Container(
          height: 45,
          width: 45,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: grey1,
            borderRadius: BorderRadius.circular(10),
          ),
          // child: Image.asset(''),
          child: Icon(PhosphorIconsBold.user),
        ),
        SizedBox(width: 25),
      ],
    );
  }
}

class AppBanners extends StatelessWidget {
  const AppBanners({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 25, right: 25, left: 25),
      height: 160,
      decoration: BoxDecoration(
        color: imageBg1,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    children: [
                      TextSpan(
                        text: "The Fastest In Delivery ",
                        style: TextStyle(color: Colors.black),
                      ),
                      TextSpan(
                        text: "Food",
                        style: TextStyle(color: red),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: red,
                    padding: EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 16,
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    "Order Now",
                    style: TextStyle(color: Colors.white,),
                  ),
                ),
                // SizedBox(height: 10),
                // Container(
                //   decoration: BoxDecoration(
                //     color: red,
                //     borderRadius: BorderRadius.circular(30),
                //   ),
                //   padding: EdgeInsets.symmetric(
                //     horizontal: 15,
                //     vertical: 9,
                //   ),
                //   child: Text(
                //     "Order Now",
                //     style: TextStyle(color: Colors.white),
                //   ),
                // ),
              ],
            ),
          ),
          Image.asset("assets/images/delivery.png",)
         
        ],
      ),
    );
  }
}
