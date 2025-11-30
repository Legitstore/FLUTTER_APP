import 'package:flutter/material.dart';


//
// ---------------------- CATEGORY BOX ----------------------
class CategoryBox extends StatelessWidget {
  final String title;
  final Color color;
  const CategoryBox({super.key, required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [color.withOpacity(0.8), color.withOpacity(0.5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
          child: Text(title,
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16))),
    );
  }
}

//
// ---------------------- CONSULTANT TILE ----------------------
class ConsultantTile extends StatelessWidget {
  final String name;
  final String category;
  final String imageUrl;

  const ConsultantTile(
      {super.key, required this.name, required this.category, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundImage: NetworkImage(imageUrl),
        radius: 26,
      ),
      title: Text(name, style: TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(category, style: TextStyle(color: Colors.grey[600])),
      trailing: Icon(Icons.more_horiz, color: Colors.grey),
    );
  }
}























