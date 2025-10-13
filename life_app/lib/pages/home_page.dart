import 'package:flutter/material.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       // child: Text("Welcome to Home Page"), ,
//       child: Column(
//         children: [
//           Text('Welcome to Home Page'),
//           Text('It is my privilege to welcome you to the Winners Chapel Charlotte Website; the home of the sent word, the right word and the word in season. Charlotte is a branch of the Living Faith Church Worldwide where Dr. David Oyedepo is the Presiding Bishop We are glad you have come to this website because we know your life will never be the same again. Take time to browse through the site and we know it would be a blessing to you. Please join us for any one of our weekly services and, as you come, God will meet you at every point of your need.'),
//         ],
//       ),
//     );
//   }
// }



class HomePage extends StatelessWidget {
  const HomePage({super.key});

  
  @override


  Widget build(BuildContext context) {
    // sample list items to simulate a feed
    final items = List.generate(20, (i) => "Post #${i + 1}");

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            const Text(
              'Welcome to Home Page',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),           

            // 👇 Dynamic feed items like Twitter
            ...items.map((post) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'This is a sample post body. Scroll down to see more content. '
                      'This mimics how a Twitter feed behaves with multiple posts.',
                      style: TextStyle(fontSize: 15, height: 1.4),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }











  //   Widget build(BuildContext context) {
  //     // sample list items to simulate a feed
  //     // final items = List.generate(20, (i) => "Post #${i + 1}");

  //     return Scaffold(
  //       body: SafeArea(
  //         child: SingleChildScrollView(  // 👈 makes the page scrollable
  //           padding: const EdgeInsets.all(16.0), // add some breathing space
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start, // align left
  //             children: const [
  //               Text(
  //                 'Welcome to Home Page',
  //                 style: TextStyle(
  //                   fontSize: 22,
  //                   fontWeight: FontWeight.bold,
  //                 ),
  //               ),
  //               SizedBox(height: 12),
  //               Text(
  //                 'Long body text here to create a scrollable feed. '
  //                 'Repeat content to make the screen scrollable and test AppBar behavior.',
  //                 style: TextStyle(fontSize: 15, height: 1.4),
  //               ),
  //               SizedBox(height: 30),
  //               Text(
  //                 'More content can go here... and it will scroll!',
  //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
  //               ),

  //             ],
  //           ),
  //         ),
  //       ),
  //     );
  //   }
}
