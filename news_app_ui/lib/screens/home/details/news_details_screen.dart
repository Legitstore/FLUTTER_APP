import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:news_app_ui/widgets/constants.dart';


class NewsDetailsScreen extends StatelessWidget {
  const NewsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Transparent background to allow image and gradient to show through
      backgroundColor: Colors.transparent,

      // Custom AppBar with transparent background and no elevation
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,

        // Back button styled as a circular icon
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.grey.shade200.withOpacity(.2),
            child: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(MdiIcons.chevronLeft, color: kWhiteColor),
            ),
          ),
        ),

        // Action buttons: bookmark and more options
        actions: [
          CircleAvatar(
            backgroundColor: Colors.grey.shade200.withOpacity(.2),
            child: IconButton(
              onPressed: () {},
              icon: Icon(MdiIcons.bookmarkOutline, color: kWhiteColor),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: Colors.grey.shade200.withOpacity(.2),
            child: IconButton(
              onPressed: () {},
              icon: Icon(MdiIcons.dotsHorizontal, color: kWhiteColor),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),

      // Allows body to extend behind the AppBar
      extendBodyBehindAppBar: true,

      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Background image at the top of the screen
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Align(
              alignment: Alignment.topCenter,
              child: SizedBox(
                height: MediaQuery.of(context).size.height / 2,
                width: double.infinity,
                child: Image.network(
                  "https://images.unsplash.com/photo-1605050825077-289f85b6cf43?w=600",
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
          ),

          // Gradient overlay for better text readability
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black54, Colors.black87],
                ),
              ),
            ),
          ),

          // Text content positioned over the image
          Positioned(
            top: 270,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Sports",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),

                const SizedBox(height: 12),

                // News headline
                const Text(
                  "Alexander wears modified helmet in road races",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 6),

                // Trending label and timestamp
                const Text(
                  "Trending • 6 hours ago",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          // Bottom sheet with article content
          Container(
            height: MediaQuery.of(context).size.height / 2,
            decoration: BoxDecoration(
              color: kWhiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    //? Author and source info
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.red,
                          child: Text(
                            "CNN",
                            style: TextStyle(color: kWhiteColor, fontSize: 10),
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "CNN Indonesia",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: kTextColor,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.check_circle, color: Colors.blue, size: 18),
                      ],
                    ),
          
                    SizedBox(height: 20),
          
                    // Article paragraph 1
                    Text(
                      "As a tech department, we're usually pretty good at spotting tech "
                      "that's out of the ordinary. During time trials we're used to "
                      "seeing new aero innovation...",
                      textAlign: TextAlign.justify,
                      style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
                    ),
          
                    SizedBox(height: 15),
          
                    // Article paragraph 2
                    Text(
                      "A case in point throughout the Volta ao Algarve, Alexander "
                      "Kristoff has been wearing an old discontinued helmet...",
                      textAlign: TextAlign.justify,
                      style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
                    ),
          
                    SizedBox(height: 15),
          
                    // Article paragraph 3 (repeated for layout demo)
                    Text(
                      "A case in point throughout the Volta ao Algarve, Alexander "
                      "Kristoff has been wearing an old discontinued helmet...",
                      textAlign: TextAlign.justify,
                      style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
                    ),
                    SizedBox(height: 15),

                    Text(
                      "As a tech department, we're usually pretty good at spotting tech "
                      "that's out of the ordinary. During time trials we're used to "
                      "seeing new aero innovation...",
                      textAlign: TextAlign.justify,
                      style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
                    ),
          
                    SizedBox(height: 15),
          
                    // Article paragraph 2
                    Text(
                      "A case in point throughout the Volta ao Algarve, Alexander "
                      "Kristoff has been wearing an old discontinued helmet...",
                      textAlign: TextAlign.justify,
                      style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
                    ),
          
                    SizedBox(height: 15),
                    // Article paragraph 2
                    Text(
                      "A case in point throughout the Volta ao Algarve, Alexander "
                      "Kristoff has been wearing an old discontinued helmet...",
                      textAlign: TextAlign.justify,
                      style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
                    ),
          
                    SizedBox(height: 15),
          
                    // Article paragraph 3 (repeated for layout demo)
                    Text(
                      "A case in point throughout the Volta ao Algarve, Alexander "
                      "Kristoff has been wearing an old discontinued helmet...",
                      style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
                    ),
                    Text(
                      "As a tech department, we're usually pretty good at spotting tech "
                      "that's out of the ordinary. During time trials we're used to "
                      "seeing new aero innovation...",
                      style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
                    ),
          
                    SizedBox(height: 15),
          
                    // Article paragraph 2
                    Text(
                      "A case in point throughout the Volta ao Algarve, Alexander "
                      "Kristoff has been wearing an old discontinued helmet...",
                      style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
                    ),
          
                    SizedBox(height: 15),
          
                    
          
                   
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  
  
  }
}



// class NewsDetailsScreen extends StatelessWidget {
//   const NewsDetailsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // Transparent background to allow image and gradient to show through
//       backgroundColor: Colors.transparent,

//       // Custom AppBar with transparent background and no elevation
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         automaticallyImplyLeading: false,

//         // Back button styled as a circular icon
//         leading: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: CircleAvatar(
//             backgroundColor: Colors.grey.shade200.withOpacity(.2),
//             child: IconButton(
//               onPressed: () => Navigator.pop(context),
//               icon: Icon(MdiIcons.chevronLeft, color: kWhiteColor),
//             ),
//           ),
//         ),

//         // Action buttons: bookmark and more options
//         actions: [
//           CircleAvatar(
//             backgroundColor: Colors.grey.shade200.withOpacity(.2),
//             child: IconButton(
//               onPressed: () {},
//               icon: Icon(MdiIcons.bookmarkOutline, color: kWhiteColor),
//             ),
//           ),
//           const SizedBox(width: 8),
//           CircleAvatar(
//             backgroundColor: Colors.grey.shade200.withOpacity(.2),
//             child: IconButton(
//               onPressed: () {},
//               icon: Icon(MdiIcons.dotsHorizontal, color: kWhiteColor),
//             ),
//           ),
//           const SizedBox(width: 8),
//         ],
//       ),

//       // Allows body to extend behind the AppBar
//       extendBodyBehindAppBar: true,

//       body: Stack(
//         alignment: Alignment.bottomCenter,
//         children: [
//           // Background image at the top of the screen
//           SizedBox(
//             height: double.infinity,
//             width: double.infinity,
//             child: Align(
//               alignment: Alignment.topCenter,
//               child: SizedBox(
//                 height: 330,
//                 width: double.infinity,
//                 child: Image.network(
//                   "https://images.unsplash.com/photo-1605050825077-289f85b6cf43?w=600",
//                   fit: BoxFit.cover,
//                   alignment: Alignment.topCenter,
//                 ),
//               ),
//             ),
//           ),

//           // Gradient overlay for better text readability
//           Positioned.fill(
//             child: Container(
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [Colors.transparent, Colors.black54, Colors.black87],
//                 ),
//               ),
//             ),
//           ),

//           // Text content positioned over the image
//           Positioned(
//             top: 150,
//             left: 20,
//             right: 20,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Category badge
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: Colors.blue,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: const Text(
//                     "Sports",
//                     style: TextStyle(color: Colors.white, fontSize: 14),
//                   ),
//                 ),

//                 const SizedBox(height: 12),

//                 // News headline
//                 const Text(
//                   "Alexander wears modified helmet in road races",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     height: 1.2,
//                   ),
//                 ),

//                 const SizedBox(height: 6),

//                 // Trending label and timestamp
//                 const Text(
//                   "Trending • 6 hours ago",
//                   style: TextStyle(color: Colors.white70, fontSize: 14),
//                 ),
//               ],
//             ),
//           ),

//           // Bottom sheet with article content
//           Container(
//             height: 520,
//             decoration: BoxDecoration(
//               color: kWhiteColor,
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(20),
//                 topRight: Radius.circular(20),
//               ),
//             ),
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     //? Author and source info
//                     Row(
//                       children: [
//                         CircleAvatar(
//                           backgroundColor: Colors.red,
//                           child: Text(
//                             "CNN",
//                             style: TextStyle(color: kWhiteColor, fontSize: 10),
//                           ),
//                         ),
//                         SizedBox(width: 10),
//                         Text(
//                           "CNN Indonesia",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: kTextColor,
//                           ),
//                         ),
//                         SizedBox(width: 4),
//                         Icon(Icons.check_circle, color: Colors.blue, size: 18),
//                       ],
//                     ),
          
//                     SizedBox(height: 20),
          
//                     // Article paragraph 1
//                     Text(
//                       "As a tech department, we're usually pretty good at spotting tech "
//                       "that's out of the ordinary. During time trials we're used to "
//                       "seeing new aero innovation...",
//                       style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//                     ),
          
//                     SizedBox(height: 15),
          
//                     // Article paragraph 2
//                     Text(
//                       "A case in point throughout the Volta ao Algarve, Alexander "
//                       "Kristoff has been wearing an old discontinued helmet...",
//                       style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//                     ),
          
//                     SizedBox(height: 15),
          
//                     // Article paragraph 3 (repeated for layout demo)
//                     Text(
//                       "A case in point throughout the Volta ao Algarve, Alexander "
//                       "Kristoff has been wearing an old discontinued helmet...",
//                       style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//                     ),
//                     Text(
//                       "As a tech department, we're usually pretty good at spotting tech "
//                       "that's out of the ordinary. During time trials we're used to "
//                       "seeing new aero innovation...",
//                       style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//                     ),
          
//                     SizedBox(height: 15),
          
//                     // Article paragraph 2
//                     Text(
//                       "A case in point throughout the Volta ao Algarve, Alexander "
//                       "Kristoff has been wearing an old discontinued helmet...",
//                       style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//                     ),
          
//                     SizedBox(height: 15),
          
//                     // Article paragraph 3 (repeated for layout demo)
//                     Text(
//                       "A case in point throughout the Volta ao Algarve, Alexander "
//                       "Kristoff has been wearing an old discontinued helmet...",
//                       style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//                     ),
//                     Text(
//                       "As a tech department, we're usually pretty good at spotting tech "
//                       "that's out of the ordinary. During time trials we're used to "
//                       "seeing new aero innovation...",
//                       style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//                     ),
          
//                     SizedBox(height: 15),
          
//                     // Article paragraph 2
//                     Text(
//                       "A case in point throughout the Volta ao Algarve, Alexander "
//                       "Kristoff has been wearing an old discontinued helmet...",
//                       style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//                     ),
          
//                     SizedBox(height: 15),
          
//                     // Article paragraph 3 (repeated for layout demo)
//                     Text(
//                       "A case in point throughout the Volta ao Algarve, Alexander "
//                       "Kristoff has been wearing an old discontinued helmet...",
//                       style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

















// class NewsDetailsScreen extends StatelessWidget {
//   const NewsDetailsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       //  backgroundColor: Colors.black,
//       backgroundColor: Colors.transparent,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         automaticallyImplyLeading: false,
//         leading: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: CircleAvatar(
//             backgroundColor: Colors.grey.shade200.withOpacity(.2),
//             child: IconButton(
//               onPressed: () => Navigator.pop(context),
//               icon: Icon(MdiIcons.chevronLeft, color: kWhiteColor),
//             ),
//           ),
//         ),
//         actions: [
//           CircleAvatar(
//             backgroundColor: Colors.grey.shade200.withOpacity(.2),
//             // backgroundColor: kTextLightColor.withOpacity(.2),
//             child: IconButton(
//               onPressed: () {},
//               icon: Icon(MdiIcons.bookmarkOutline, color: kWhiteColor),
//             ),
//           ),
//           const SizedBox(width: 8),
//           CircleAvatar(
//             backgroundColor: Colors.grey.shade200.withOpacity(.2),
//             child: IconButton(
//               onPressed: () {},
//               icon: Icon(MdiIcons.dotsHorizontal, color: kWhiteColor),
//             ),
//           ),
//           const SizedBox(width: 8),
//         ],
//       ),

//       extendBodyBehindAppBar: true,

//       body: Stack(
//         alignment: Alignment.bottomCenter,
//         children: [
//           Container(
//             height: double.infinity,
//             width: double.infinity,
//             child: Align(
//               alignment: Alignment.topCenter,
//               child: SizedBox(
//                 height: 330,
//                 width: double.infinity,
//                 child: Image.network(
//                   "https://images.unsplash.com/photo-1605050825077-289f85b6cf43?w=600",
//                   fit: BoxFit.cover,
//                   alignment: Alignment.topCenter,
//                 ),
//               ),
//             ),
//           ),

//           //! 🌈 Dark gradient overlay (for readable text)
//           Positioned.fill(
//             child: Container(
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [Colors.transparent, Colors.black54, Colors.black87],
//                 ),
//               ),
//             ),
//           ),

//           /// ----------------------------------
//           /// 2. TEXT CONTENT ON IMAGE
//           /// ----------------------------------
//           Positioned(
//             top: 150,
//             left: 20,
//             right: 20,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 /// Category Badge
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.blue,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: const Text(
//                     "Sports",
//                     style: TextStyle(color: Colors.white, fontSize: 14),
//                   ),
//                 ),

//                 const SizedBox(height: 12),

//                 /// Title
//                 const Text(
//                   "Alexander wears modified helmet in road races",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     height: 1.2,
//                   ),
//                 ),

//                 const SizedBox(height: 6),

//                 /// Trending + Time
//                 const Text(
//                   "Trending • 6 hours ago",
//                   style: TextStyle(color: Colors.white70, fontSize: 14),
//                 ),
//               ],
//             ),
//           ),

//           Container(
//             height: 300,
//             decoration: BoxDecoration(
//               color: kWhiteColor,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(20),
//                 topRight: Radius.circular(20),
//               ),
//             ),
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Row(
//                       children: [
//                         CircleAvatar(
//                           backgroundColor: Colors.red,
//                           child: Text(
//                             "CNN",
//                             style: TextStyle(
//                               color: kWhiteColor,
//                               fontSize: 10,
//                             ),
//                           ),
//                         ),
//                         SizedBox(width: 10),
//                         Text(
//                           "CNN Indonesia",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: kTextColor,
//                           ),
//                         ),
//                         SizedBox(width: 4),
//                         Icon(
//                           Icons.check_circle,
//                           color: Colors.blue,
//                           size: 18,
//                         ),
//                       ],
//                     ),
              
//                     SizedBox(height: 20),
              
//                     Text(
//                       "As a tech department, we're usually pretty good at spotting tech "
//                       "that's out of the ordinary. During time trials we're used to "
//                       "seeing new aero innovation...",
//                       style: TextStyle(
//                         fontSize: 15,
//                         height: 1.5,
//                         color: kTextColor,
//                       ),
//                     ),
              
//                     SizedBox(height: 15),
              
//                     Text(
//                       "A case in point throughout the Volta ao Algarve, Alexander "
//                       "Kristoff has been wearing an old discontinued helmet...",
//                       style: TextStyle(
//                         fontSize: 15,
//                         height: 1.5,
//                         color: kTextColor,
//                       ),
//                     ),
              
//                     SizedBox(height: 15),
              
//                     Text(
//                       "A case in point throughout the Volta ao Algarve, Alexander "
//                       "Kristoff has been wearing an old discontinued helmet...",
//                       style: TextStyle(
//                         fontSize: 15,
//                         height: 1.5,
//                         color: kTextColor,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),

//           // Expanded(
//           //   child: SingleChildScrollView(
//           //     child: Container(
//           //       height: 300,
//           //       decoration: BoxDecoration(
//           //         color: kWhiteColor,
//           //         borderRadius: BorderRadius.only(
//           //           topLeft: Radius.circular(20),
//           //           topRight: Radius.circular(20),
//           //         ),
//           //       ),

//           //        child: Column(
//           //         crossAxisAlignment: CrossAxisAlignment.start,
//           //         children: const [
//           //           Row(
//           //             children: [
//           //               CircleAvatar(
//           //                 backgroundColor: Colors.red,
//           //                 child: Text("CNN",
//           //                     style:
//           //                         TextStyle(color: kWhiteColor, fontSize: 10)),
//           //               ),
//           //               SizedBox(width: 10),
//           //               Text(
//           //                 "CNN Indonesia",
//           //                 style: TextStyle(
//           //                   fontSize: 16,
//           //                   fontWeight: FontWeight.bold,
//           //                 ),
//           //               ),
//           //               SizedBox(width: 4),
//           //               Icon(Icons.check_circle, color: Colors.blue, size: 18),
//           //             ],
//           //           ),

//           //           SizedBox(height: 20),

//           //           Text(
//           //             "As a tech department, we're usually pretty good at spotting tech "
//           //             "that's out of the ordinary. During time trials we're used to "
//           //             "seeing new aero innovation...",
//           //             style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//           //           ),

//           //           SizedBox(height: 15),

//           //           Text(
//           //             "A case in point throughout the Volta ao Algarve, Alexander "
//           //             "Kristoff has been wearing an old discontinued helmet...",
//           //             style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//           //           ),
//           //           SizedBox(height: 15),

//           //           Text(
//           //             "A case in point throughout the Volta ao Algarve, Alexander "
//           //             "Kristoff has been wearing an old discontinued helmet...",
//           //             style: TextStyle(fontSize: 15, height: 1.5, color: kTextColor),
//           //           ),
//           //         ],
//           //       ),
//           //     ),
//           //   ),
//           // ),
//         ],
//       ),
//     );
//   }
// }











