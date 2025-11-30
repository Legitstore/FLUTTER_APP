import 'package:cnn_news_app/models/publisher_list.dart';
import 'package:cnn_news_app/widgets/constants.dart';
import 'package:flutter/material.dart';



class PublishersFilter extends StatefulWidget {
  const PublishersFilter({
    super.key,
  });

  @override
  State<PublishersFilter> createState() => _PublishersFilterState();
}

class _PublishersFilterState extends State<PublishersFilter> {
  int selectedIndex = 0; // optional: to highlight active publisher

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(publishers.length, (index) {
          final item = publishers[index];
          final bool isLast = index == publishers.length - 1;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });

              // Do whatever you want on tap…
              print("Selected publisher: ${item.name}");
            },
            child: Container(
              margin: EdgeInsets.only(
                right: isLast ? 0 : kDefaultPadding, // FIX: last has no margin
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(item.imageUrl),
                  ),

                  SizedBox(height: 6),

                  Text(
                    item.name,
                    style: TextStyle(
                      color: selectedIndex == index
                          ? kBlueColor
                          : kBlackColor,
                      fontSize: 12,
                      fontWeight: selectedIndex == index
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}


// class PublishersFilter extends StatefulWidget {
//   const PublishersFilter({
//     super.key,
//   });

//   @override
//   State<PublishersFilter> createState() => _PublishersFilterState();
// }

// class _PublishersFilterState extends State<PublishersFilter> {

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: Row(
//         children: [
      
//           Container(
//             margin: EdgeInsets.only(right: kDefaultPadding),
//             child: Column(
//               children: [
//                 CircleAvatar(
//                   radius: 20,
//                   backgroundImage: NetworkImage(
//                     "https://media.istockphoto.com/id/2193790403/photo/businessman-going-to-work-on-electric-scooter.webp?a=1&b=1&s=612x612&w=0&k=20&c=bTiARTncg846k0CnEHdeOZKz6Omi-Z1SIJVqkofYtG8=",
//                   ),
//                 ),
            
//                 Text(
//                   "CNN News",
//                   style: TextStyle(
//                     color: kBlackColor,
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
          
//           ),
         
//           Container(
//             margin: EdgeInsets.only(right: kDefaultPadding),
//             child: Column(
//               children: [
//                 CircleAvatar(
//                   radius: 20,
//                   backgroundImage: NetworkImage(
//                     "https://media.istockphoto.com/id/2193790403/photo/businessman-going-to-work-on-electric-scooter.webp?a=1&b=1&s=612x612&w=0&k=20&c=bTiARTncg846k0CnEHdeOZKz6Omi-Z1SIJVqkofYtG8=",
//                   ),
//                 ),
            
//                 Text(
//                   "CNN News",
//                   style: TextStyle(
//                     color: kBlackColor,
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
          
//           ),
         
//           Container(
//             margin: EdgeInsets.only(right: kDefaultPadding),
//             child: Column(
//               children: [
//                 CircleAvatar(
//                   radius: 20,
//                   backgroundImage: NetworkImage(
//                     "https://media.istockphoto.com/id/2193790403/photo/businessman-going-to-work-on-electric-scooter.webp?a=1&b=1&s=612x612&w=0&k=20&c=bTiARTncg846k0CnEHdeOZKz6Omi-Z1SIJVqkofYtG8=",
//                   ),
//                 ),
            
//                 Text(
//                   "CNN News",
//                   style: TextStyle(
//                     color: kBlackColor,
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
          
//           ),
         
//           Container(
//             margin: EdgeInsets.only(right: kDefaultPadding),
//             child: Column(
//               children: [
//                 CircleAvatar(
//                   radius: 20,
//                   backgroundImage: NetworkImage(
//                     "https://media.istockphoto.com/id/2193790403/photo/businessman-going-to-work-on-electric-scooter.webp?a=1&b=1&s=612x612&w=0&k=20&c=bTiARTncg846k0CnEHdeOZKz6Omi-Z1SIJVqkofYtG8=",
//                   ),
//                 ),
            
//                 Text(
//                   "CNN News",
//                   style: TextStyle(
//                     color: kBlackColor,
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
          
//           ),
         
//           Container(
//             margin: EdgeInsets.only(right: kDefaultPadding),
//             child: Column(
//               children: [
//                 CircleAvatar(
//                   radius: 20,
//                   backgroundImage: NetworkImage(
//                     "https://media.istockphoto.com/id/2193790403/photo/businessman-going-to-work-on-electric-scooter.webp?a=1&b=1&s=612x612&w=0&k=20&c=bTiARTncg846k0CnEHdeOZKz6Omi-Z1SIJVqkofYtG8=",
//                   ),
//                 ),
            
//                 Text(
//                   "CNN News",
//                   style: TextStyle(
//                     color: kBlackColor,
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
          
//           ),
         
//         ],
//       ),
//     );
//   }
// }



