import 'package:flutter/material.dart';

class EmoticonFace extends StatelessWidget {

    final String emoticonface;



  const EmoticonFace({super.key, required this.emoticonface});



  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[600],
        borderRadius: BorderRadius.circular(12),
      ),
      // child: Icon(Icons.notifications, color: Colors.white),
      child: Text(
        emoticonface,
        style: TextStyle(
          fontSize: 20,
        ),
      ),
    );
  }
}
