import 'package:flutter/material.dart';
import 'package:mentalhealthapp/constants.dart';
import 'package:mentalhealthapp/screen/components/body.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: buildAppBar(context),
      body: Body(),
    );
  }




  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: kPrimaryColor,       
      
      title: RichText(
        
        text: TextSpan(
          children: [
            TextSpan(
              text: 'Hi EasyTech\n',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)

            ),

            const WidgetSpan(
              child: SizedBox(height: 20),
            ),
            TextSpan(
              text: '5 Nov 2025',
              style: TextStyle(
                color: kPrimaryTextColor, fontSize: 12,
              )
            ),
          ]
        ),
      ),

      actions: [
        Container(
          // padding: EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: kPrimaryTextColor,
            // color: Colors.amber,
            borderRadius: BorderRadius.circular(6)
          ),
          child: IconButton(
            onPressed: () {}, 
            icon: Icon(
              Icons.notifications, 
              color: Colors.white,
            ),
          ),
        ),
         SizedBox(width: kDefaultPadding / 2,)
      ],
    );
  }
}





