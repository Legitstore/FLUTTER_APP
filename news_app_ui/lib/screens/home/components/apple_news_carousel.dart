// import 'package:flutter/material.dart';

// class AppleNewsCarousel extends StatefulWidget {
//   const AppleNewsCarousel({super.key});

//   @override
//   _AppleNewsCarouselState createState() => _AppleNewsCarouselState();
// }

// class _AppleNewsCarouselState extends State<AppleNewsCarousel> {
//   final PageController _controller = PageController(viewportFraction: 0.86);

//    final List<Map<String, String>> newsItems = [
//     {
//       "image": "https://images.unsplash.com/photo-1761839257664-ecba169506c1?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDF8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw4fHx8ZW58MHx8fHx8",
//       "title": "Breaking: Market Hits All-Time High",
//       "subtitle": "Analysts say the surge is driven by tech giants."
//     },
//     {
//       "image": "https://images.unsplash.com/photo-1761839256545-4268b03606c0?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//       "title": "New Discovery Changes Science",
//       "subtitle": "Researchers reveal a breakthrough in physics."
//     },
//     {
//       "image": "https://images.unsplash.com/photo-1761839257144-297ce252742e?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDF8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwxNXx8fGVufDB8fHx8fA%3D%3D",
//       "title": "Travel: Top Destinations 2025",
//       "subtitle": "Your guide to the most beautiful places."
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       // height: 360,
//       height: 200, // ⬅ REDUCED HEIGHT
//       child: PageView.builder(
//         controller: _controller,
//         itemCount: newsItems.length,
//         itemBuilder: (context, index) {
//           return AnimatedBuilder(
//             animation: _controller,
//             builder: (context, child) {
//               double scale = 1.0;
//               if (_controller.position.haveDimensions) {
//                 scale = (_controller.page! - index).abs();
//                 scale = (1 - scale * 0.2).clamp(0.85, 1.0);
//               }

//               return Transform.scale(
//                 scale: scale,
//                 child: child,
//               );
//             },
//             child: _buildNewsCard(newsItems[index]),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildNewsCard(Map<String, String> item) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 18),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(22),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(.12),
//             blurRadius: 16,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(22),
//         child: Stack(
//           children: [
//             // IMAGE
//             Positioned.fill(
//               child: Image.network(
//                 item["image"]!,
//                 fit: BoxFit.cover,
//               ),
//             ),

//             // GRADIENT OVERLAY
//             Positioned.fill(
//               child: Container(
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     colors: [
//                       Colors.transparent,
//                       Colors.black54,
//                       Colors.black87,
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             // TEXT INSIDE IMAGE
//             Positioned(
//               left: 18,
//               right: 18,
//               bottom: 18,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     item["title"]!,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       height: 1.2,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     item["subtitle"]!,
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(.9),
//                       fontSize: 14,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:line_icons/line_icons.dart'; // for the verified icon

// class AppleNewsCarousel extends StatefulWidget {
//   const AppleNewsCarousel({super.key});

//   @override
//   _AppleNewsCarouselState createState() => _AppleNewsCarouselState();
// }

// class _AppleNewsCarouselState extends State<AppleNewsCarousel> {
//   final PageController _controller = PageController(viewportFraction: 0.86);
//   int _currentPage = 0;

//   final List<Map<String, String>> newsItems = [
//     {
//       "category": "Sports",
//       "image":
//           "https://images.unsplash.com/photo-1517649763962-0c623066013b?w=800",
//       "source": "CNN Indonesia",
//       "time": "6 hours ago",
//       "title": "Alexander wears modified helmet in road races"
//     },
//     {
//       "category": "World",
//       "image":
//           "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800",
//       "source": "BBC News",
//       "time": "2 hours ago",
//       "title": "New global climate deal announced at summit"
//     },
//     {
//       "category": "Technology",
//       "image":
//           "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800",
//       "source": "TechCrunch",
//       "time": "10 hours ago",
//       "title": "AI revolutionizes everyday workspaces"
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(
//           height: 220,
//           child: PageView.builder(
//             controller: _controller,
//             itemCount: newsItems.length,
//             onPageChanged: (index) => setState(() => _currentPage = index),
//             itemBuilder: (context, index) {
//               return AnimatedBuilder(
//                 animation: _controller,
//                 builder: (context, child) {
//                   double scale = 1.0;
//                   if (_controller.position.haveDimensions) {
//                     scale = (_controller.page! - index).abs();
//                     scale = (1 - scale * 0.2).clamp(0.85, 1.0);
//                   }
//                   return Transform.scale(scale: scale, child: child);
//                 },
//                 child: _buildNewsCard(newsItems[index]),
//               );
//             },
//           ),
//         ),
//         const SizedBox(height: 10),
//         _buildIndicator(),
//       ],
//     );
//   }

//   Widget _buildNewsCard(Map<String, String> item) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(22),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(.12),
//             blurRadius: 16,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(22),
//         child: Stack(
//           children: [
//             // IMAGE
//             Positioned.fill(
//               child: Image.network(
//                 item["image"]!,
//                 fit: BoxFit.cover,
//               ),
//             ),

//             // GRADIENT OVERLAY
//             Positioned.fill(
//               child: Container(
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     colors: [
//                       Colors.transparent,
//                       Colors.black54,
//                       Colors.black87,
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             // CATEGORY LABEL
//             Positioned(
//               top: 16,
//               left: 16,
//               child: Container(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                 decoration: BoxDecoration(
//                   color: Colors.blueAccent,
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: Text(
//                   item["category"]!,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 13,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),

//             // TEXT CONTENT
//             Positioned(
//               left: 18,
//               right: 18,
//               bottom: 18,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Text(
//                         item["source"]!,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const SizedBox(width: 4),
//                       const Icon(LineIcons.checkCircle,
//                           size: 14, color: Colors.white),
//                       const SizedBox(width: 6),
//                       Text(
//                         "• ${item["time"]}",
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.85),
//                           fontSize: 12,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     item["title"]!,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       height: 1.2,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(
//         newsItems.length,
//         (index) => AnimatedContainer(
//           duration: const Duration(milliseconds: 300),
//           margin: const EdgeInsets.symmetric(horizontal: 4),
//           width: _currentPage == index ? 22 : 8,
//           height: 8,
//           decoration: BoxDecoration(
//             color: _currentPage == index ? Colors.blueAccent : Colors.grey[400],
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:line_icons/line_icons.dart'; // ✅ For verified check icon

// class AppleNewsCarousel extends StatefulWidget {
//   const AppleNewsCarousel({super.key});

//   @override
//   _AppleNewsCarouselState createState() => _AppleNewsCarouselState();
// }

// class _AppleNewsCarouselState extends State<AppleNewsCarousel> {
//   final PageController _controller = PageController(viewportFraction: 0.86);
//   int _currentPage = 0;

//   final List<Map<String, String>> newsItems = [
//     {
//       "category": "Sports",
//       "image":
//           "https://images.unsplash.com/photo-1517649763962-0c623066013b?w=800",
//       "source": "CNN Indonesia",
//       "time": "6 hours ago",
//       "title": "Alexander wears modified helmet in road races"
//     },
//     {
//       "category": "World",
//       "image":
//           "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800",
//       "source": "BBC News",
//       "time": "2 hours ago",
//       "title": "New global climate deal announced at summit"
//     },
//     {
//       "category": "Technology",
//       "image":
//           "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800",
//       "source": "TechCrunch",
//       "time": "10 hours ago",
//       "title": "AI revolutionizes everyday workspaces"
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(
//           height: 240,
//           child: PageView.builder(
//             controller: _controller,
//             itemCount: newsItems.length,
//             onPageChanged: (index) => setState(() => _currentPage = index),
//             itemBuilder: (context, index) {
//               return AnimatedBuilder(
//                 animation: _controller,
//                 builder: (context, child) {
//                   double value = 1.0;
//                   if (_controller.position.haveDimensions) {
//                     value = (_controller.page! - index).abs();
//                     value = (1 - (value * 0.2)).clamp(0.85, 1.0);
//                   }
//                   return Center(
//                     child: SizedBox(
//                       height: Curves.easeOut.transform(value) * 220,
//                       child: child,
//                     ),
//                   );
//                 },
//                 child: _buildNewsCard(newsItems[index]),
//               );
//             },
//           ),
//         ),
//         const SizedBox(height: 12),
//         _buildIndicator(),
//       ],
//     );
//   }

//   Widget _buildNewsCard(Map<String, String> item) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(22),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(.12),
//             blurRadius: 16,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(22),
//         child: Stack(
//           children: [
//             // IMAGE
//             Positioned.fill(
//               child: Image.network(
//                 item["image"]!,
//                 fit: BoxFit.cover,
//               ),
//             ),

//             // GRADIENT OVERLAY
//             Positioned.fill(
//               child: Container(
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     colors: [
//                       Colors.transparent,
//                       Colors.black54,
//                       Colors.black87,
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             // CATEGORY LABEL
//             Positioned(
//               top: 16,
//               left: 16,
//               child: Container(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                 decoration: BoxDecoration(
//                   color: Colors.blueAccent,
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: Text(
//                   item["category"]!,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 13,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),

//             // TEXT CONTENT
//             Positioned(
//               left: 18,
//               right: 18,
//               bottom: 18,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Text(
//                         item["source"]!,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const SizedBox(width: 4),
//                       const Icon(
//                         LineIcons.checkCircle,
//                         size: 14,
//                         color: Colors.white,
//                       ),
//                       const SizedBox(width: 6),
//                       Text(
//                         "• ${item["time"]}",
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.85),
//                           fontSize: 12,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     item["title"]!,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       height: 1.2,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(
//         newsItems.length,
//         (index) => AnimatedContainer(
//           duration: const Duration(milliseconds: 300),
//           margin: const EdgeInsets.symmetric(horizontal: 4),
//           width: _currentPage == index ? 22 : 8,
//           height: 8,
//           decoration: BoxDecoration(
//             color:
//                 _currentPage == index ? Colors.blueAccent : Colors.grey[400],
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//       ),
//     );
//   }
// }

// !======================== GOOD ONE ========================

// import 'package:flutter/material.dart';
// import 'package:line_icons/line_icons.dart'; // For verified check icon

// class AppleNewsCarousel extends StatefulWidget {
//   const AppleNewsCarousel({super.key});

//   @override
//   _AppleNewsCarouselState createState() => _AppleNewsCarouselState();
// }

// class _AppleNewsCarouselState extends State<AppleNewsCarousel> {
//   final PageController _controller = PageController(viewportFraction: 0.86);
//   int _currentPage = 0;

//   final List<Map<String, String>> newsItems = [
//     {
//       "category": "Sports",
//       "image":
//           "https://images.unsplash.com/photo-1517649763962-0c623066013b?w=800",
//       "source": "CNN Indonesia",
//       "time": "6 hours ago",
//       "title": "Alexander wears modified helmet in road races"
//     },
//     {
//       "category": "World",
//       "image":
//           "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800",
//       "source": "BBC News",
//       "time": "2 hours ago",
//       "title": "New global climate deal announced at summit"
//     },
//     {
//       "category": "Technology",
//       "image":
//           "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800",
//       "source": "TechCrunch",
//       "time": "10 hours ago",
//       "title": "AI revolutionizes everyday workspaces"
//     },
//     {
//       "category": "Sports",
//       "image":
//           "https://images.unsplash.com/photo-1517649763962-0c623066013b?w=800",
//       "source": "CNN Indonesia",
//       "time": "6 hours ago",
//       "title": "Alexander wears modified helmet in road races"
//     },
//     {
//       "category": "World",
//       "image":
//           "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800",
//       "source": "BBC News",
//       "time": "2 hours ago",
//       "title": "New global climate deal announced at summit"
//     },
//     {
//       "category": "Technology",
//       "image":
//           "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800",
//       "source": "TechCrunch",
//       "time": "10 hours ago",
//       "title": "AI revolutionizes everyday workspaces"
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(
//           height: 180,
//           child: PageView.builder(
//             controller: _controller,
//             itemCount: newsItems.length,
//             onPageChanged: (index) => setState(() => _currentPage = index),
//             itemBuilder: (context, index) {
//               return AnimatedBuilder(
//                 animation: _controller,
//                 builder: (context, child) {
//                   double value = 1.0;
//                   if (_controller.position.haveDimensions) {
//                     value = (_controller.page! - index).abs();
//                     // 🟢 Softer scaling difference (1.0 vs 0.93)
//                     value = (1 - (value * 0.05)).clamp(0.93, 1.0);
//                   }
//                   return Center(
//                     child: SizedBox(
//                       height: Curves.easeOut.transform(value) * 220,
//                       child: Transform.scale(
//                         scale: value,
//                         child: child,
//                       ),
//                     ),
//                   );
//                 },
//                 child: _buildNewsCard(newsItems[index]),
//               );
//             },
//           ),
//         ),
//         const SizedBox(height: 12),
//         _buildIndicator(),
//       ],
//     );
//   }

//   Widget _buildNewsCard(Map<String, String> item) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(22),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(.12),
//             blurRadius: 16,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(22),
//         child: Stack(
//           children: [
//             // IMAGE
//             Positioned.fill(
//               child: Image.network(
//                 item["image"]!,
//                 fit: BoxFit.cover,
//               ),
//             ),

//             // GRADIENT OVERLAY
//             Positioned.fill(
//               child: Container(
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     colors: [
//                       Colors.transparent,
//                       Colors.black54,
//                       Colors.black87,
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             // CATEGORY LABEL
//             Positioned(
//               top: 16,
//               left: 16,
//               child: Container(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                 decoration: BoxDecoration(
//                   color: Colors.blueAccent,
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: Text(
//                   item["category"]!,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 13,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),

//             // TEXT CONTENT
//             Positioned(
//               left: 18,
//               right: 18,
//               bottom: 18,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Text(
//                         item["source"]!,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const SizedBox(width: 4),
//                       const Icon(
//                         LineIcons.checkCircle,
//                         size: 14,
//                         color: Colors.white,
//                       ),
//                       const SizedBox(width: 6),
//                       Text(
//                         "• ${item["time"]}",
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.85),
//                           fontSize: 12,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     item["title"]!,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       height: 1.2,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(
//         newsItems.length,
//         (index) => AnimatedContainer(
//           duration: const Duration(milliseconds: 300),
//           margin: const EdgeInsets.symmetric(horizontal: 4),
//           width: _currentPage == index ? 22 : 8,
//           height: 8,
//           decoration: BoxDecoration(
//             color:
//                 _currentPage == index ? Colors.blueAccent : Colors.grey[400],
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:line_icons/line_icons.dart'; // ✅ For the verified check icon beside the source

class AppleNewsCarousel extends StatefulWidget {
  const AppleNewsCarousel({super.key});

  @override
  _AppleNewsCarouselState createState() => _AppleNewsCarouselState();
}

class _AppleNewsCarouselState extends State<AppleNewsCarousel> {
  // Page controller to manage scrolling behavior between pages
  final PageController _controller = PageController(
    viewportFraction: 0.86,
    // initialPage: 2,
  );

  //* Tracks the current visible page index for indicator updates
  int _currentPage = 0;

  //? List of dummy news items (each one is a Map with its info)
  final List<Map<String, String>> newsItems = [
    {
      "category": "Sports",
      "image":
          "https://images.unsplash.com/photo-1517649763962-0c623066013b?w=800",
      "source": "CNN Indonesia",
      "time": "6 hours ago",
      "title": "Alexander wears modified helmet in road races",
    },
    {
      "category": "World",
      "image":
          "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800",
      "source": "BBC News",
      "time": "2 hours ago",
      "title": "New global climate deal announced at summit",
    },
    {
      "category": "Technology",
      "image":
          "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800",
      "source": "TechCrunch",
      "time": "10 hours ago",
      "title": "AI revolutionizes everyday workspaces",
    },
    {
      "category": "Sports",
      "image":
          "https://images.unsplash.com/photo-1517649763962-0c623066013b?w=800",
      "source": "CNN Indonesia",
      "time": "6 hours ago",
      "title": "Alexander wears modified helmet in road races",
    },
    {
      "category": "World",
      "image":
          "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800",
      "source": "BBC News",
      "time": "2 hours ago",
      "title": "New global climate deal announced at summit",
    },
    {
      "category": "Technology",
      "image":
          "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800",
      "source": "TechCrunch",
      "time": "10 hours ago",
      "title": "AI revolutionizes everyday workspaces",
    },
  ];

  @override
  // void initState() {
  //   super.initState();
  //   _currentPage = 2;

  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     _controller.jumpToPage(2);
  //   });
  // }

  Widget build(BuildContext context) {
    return Column(
      children: [
        // 🔹 Main carousel area
        SizedBox(
          height: 180, // total height of carousel section
          child: PageView.builder(
            controller: _controller,
            itemCount: newsItems.length,
            //? update current page index when user scrolls
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  // default scale value
                  double value = 1.0;

                  //? if we have valid scroll position data, calculate scale difference
                  // if (_controller.position.haveDimensions) {
                  //   value = (_controller.page! - index).abs();

                  //   //! 🔸 scale difference softened (1.0 vs 0.95)
                  //   //! makes side cards slightly smaller but still visible
                  //   value = (1 - (value * 0.09)).clamp(0.43, 1.0);
                  // }

                  if (_controller.hasClients &&
                      _controller.position.haveDimensions) {
                    value = (_controller.page! - index).abs();
                    value = (1 - (value * 0.09)).clamp(0.43, 1.0);
                  } else {
                    // first frame fallback → proper spacing before scroll
                    value = (index == 0) ? 1.0 : 0.91;
                  }

                  //! scale animation effect for center card
                  return Center(
                    child: SizedBox(
                      height: Curves.easeOut.transform(value) * 220,
                      child: Transform.scale(scale: value, child: child),
                    ),
                  );
                },
                //! build each card (image, text, overlay, etc.)
                child: _buildNewsCard(newsItems[index]),
              );
            },
          ),
        ),

        const SizedBox(height: 12),

        //! 🔹 Page indicator (dots below carousel)
        _buildIndicator(),
      ],
    );
  }

  // !🧱 Builds one card widget (image, gradient overlay, texts)
  Widget _buildNewsCard(Map<String, String> item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          //! soft shadow to lift card from background
          BoxShadow(
            color: Colors.black.withOpacity(.12),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            //! 🖼️ Background Image
            Positioned.fill(
              child: Image.network(item["image"]!, fit: BoxFit.cover),
            ),

            //! 🌈 Dark gradient overlay (for readable text)
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black54,
                      Colors.black87,
                    ],
                  ),
                ),
              ),
            ),

            // !🔹 Category label (e.g., "Sports")
            Positioned(
              top: 16,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  item["category"]!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            // !📰 Bottom text (source, time, title)
            Positioned(
              left: 18,
              right: 18,
              bottom: 18,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // !🔸 Row for source name, verified icon, and time
                  Row(
                    children: [
                      Text(
                        item["source"]!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        LineIcons.checkCircle,
                        size: 14,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "• ${item["time"]}",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // !🔸 Main headline
                  Text(
                    item["title"]!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // !🔵 Builds page indicator (small blue & gray dots)
  Widget _buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        newsItems.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),

          // !🔸 Reduced active width for a cleaner look (was 22 → now 16)
          width: _currentPage == index ? 16 : 8,
          height: 8,

          //! indicator colors & shape
          decoration: BoxDecoration(
            color: _currentPage == index ? Colors.blueAccent : Colors.grey[400],
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }


}
