import 'package:flutter/material.dart';

void main() =>
    runApp(MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()));

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120,
            padding: EdgeInsets.fromLTRB(20, 50, 20, 10),
            // padding: EdgeInsets.only(top: 50),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.grey[200],
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        border: InputBorder.none,
                        hintStyle: TextStyle(color: Colors.grey),
                        hintText: "Search",
                        // hint: sear
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Icon(Icons.camera_alt, color: Colors.grey[800], size: 30),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          'Stories',
                          style: TextStyle(
                            color: Colors.grey[900],
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                            letterSpacing: 1.2,
                          ),
                        ),
                        Text('See Archive'),
                      ],
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      height: 180,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          makeStory(
                            storyImage: 'assets/images/story/pastor1.jpg',
                            userImage: 'assets/images/avatar2.png',
                            userName: 'John Ken',
                          ),
                          makeStory(
                            storyImage: 'assets/images/story/about.jpg',
                            userImage: 'assets/images/avatar.jpg',
                            userName: 'Tara Eddy',
                          ),
                          makeStory(
                            storyImage: 'assets/images/story/pastor1.jpg',
                            userImage: 'assets/images/testimony.jpeg',
                            userName: 'Gavin Uyi',
                          ),
                          makeStory(
                            storyImage: 'assets/images/story/pastor1.jpg',
                            userImage: 'assets/images/avatar2.png',
                            userName: 'Henry Kenneth',
                          ),
                          makeStory(
                            storyImage: 'assets/images/story/pastor1.jpg',
                            userImage: 'assets/images/avatar2.png',
                            userName: 'Jane Leo',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 40),
                    makeFeed(
                      userName: 'John Ken',
                      userImage: 'assets/images/avatar2.png',
                      feedTime: '1 hr ago',
                      feedText:
                          'It is my privilege to welcome you to the Winners Chapel Charlotte',
                      feedImage: 'assets/images/story/web.jpg',
                    ),
                    makeFeed(
                      userName: 'John Ken',
                      userImage: 'assets/images/avatar2.png',
                      feedTime: '1 hr ago',
                      feedText:
                          'It is my privilege to welcome you to the Winners Chapel Charlotte',
                      feedImage: 'assets/images/story/web.jpg',
                    ),
                    makeFeed(
                      userName: 'John Ken',
                      userImage: 'assets/images/avatar2.png',
                      feedTime: '1 hr ago',
                      feedText:
                          'It is my privilege to welcome you to the Winners Chapel Charlotte',
                      feedImage: 'assets/images/story/web.jpg',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget makeStory({storyImage, userImage, userName}) {
    return AspectRatio(
      aspectRatio: 1.6 / 2,
      child: Container(
        margin: EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: AssetImage(storyImage),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              begin: Alignment.bottomRight,
              colors: [
                Colors.black.withOpacity(.9),
                Colors.black.withOpacity(.1),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  image: DecorationImage(
                    image: AssetImage(userImage),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Text(userName, style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }

  Widget makeFeed({
    required String userName,
    required String userImage,
    required String feedTime,
    required String feedText,
    required String feedImage,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      elevation: 2, // adds a soft shadow
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage(userImage),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: TextStyle(
                            color: Colors.grey[900],
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          feedTime,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                IconButton(
                  icon: Icon(
                    Icons.more_horiz,
                    size: 30,
                    color: Colors.grey[600],
                  ),
                  onPressed: () {},
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Feed Text
            Text(
              feedText,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[800],
                height: 1.5,
                letterSpacing: .7,
              ),
            ),

            const SizedBox(height: 20),

            // Feed Image
            feedImage.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      feedImage,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  )
                : Container(),

            const SizedBox(height: 20),

            // Likes + Comments
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    makeLike(),
                    Transform.translate(
                      offset: const Offset(-5, 0),
                      child: makeLove(),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      "2.5K",
                      style: TextStyle(fontSize: 15, color: Colors.grey[800]),
                    ),
                  ],
                ),
                Text(
                  "400 Comments",
                  style: TextStyle(fontSize: 15, color: Colors.grey[800]),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                makeLikeButton(isActive: true),
                makeCommentButton(),
                makeShareButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget makeFeed({userName, userImage, feedTime, feedText, feedImage}) {
  //   return Container(
  //     margin: EdgeInsets.only(bottom: 20),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Row(
  //               children: [
  //                 Container(
  //                   width: 50,
  //                   height: 50,
  //                   decoration: BoxDecoration(
  //                     shape: BoxShape.circle,
  //                     image: DecorationImage(
  //                       image: AssetImage(userImage),
  //                       fit: BoxFit.cover,
  //                     ),
  //                   ),
  //                 ),
  //                 SizedBox(width: 10),
  //                 Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     Text(
  //                       userName,
  //                       style: TextStyle(
  //                         color: Colors.grey[900],
  //                         fontSize: 18,
  //                         fontWeight: FontWeight.bold,
  //                         letterSpacing: 1,
  //                       ),
  //                     ),
  //                     SizedBox(height: 3),
  //                     Text(
  //                       feedTime,
  //                       style: TextStyle(color: Colors.grey, fontSize: 15),
  //                     ),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //             IconButton(
  //               icon: Icon(Icons.more_horiz, size: 30, color: Colors.grey[600]),
  //               onPressed: () {},
  //             ),
  //           ],
  //         ),
  //         SizedBox(height: 20),
  //         Text(
  //           feedText,
  //           style: TextStyle(
  //             fontSize: 15,
  //             color: Colors.grey[800],
  //             height: 1.5,
  //             letterSpacing: .7,
  //           ),
  //         ),
  //         SizedBox(height: 20),

  //         feedImage != "" ?
  //         Container(
  //           height: 200,
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(10),
  //             image: DecorationImage(
  //               image: AssetImage(feedImage),
  //               fit: BoxFit.cover,
  //             ),
  //           ),
  //         ) : Container(),
  //         SizedBox(height: 20),
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Row(
  //               children: [
  //                 makeLike(),
  //                 Transform.translate(offset: Offset(-5, 0), child: makeLove()),
  //                 SizedBox(width: 5),
  //                 Text(
  //                   "2.5K",
  //                   style: TextStyle(fontSize: 15, color: Colors.grey[800]),
  //                 ),
  //               ],
  //             ),
  //             Text(
  //               "400 Comments",
  //               style: TextStyle(fontSize: 15, color: Colors.grey[800]),
  //             ),
  //           ],
  //         ),
  //         SizedBox(height: 20),

  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             makeLikeButton(isActive: true),
  //             makeCommentButton(),
  //             makeShareButton(),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }




  Widget makeLike() {
    return Container(
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        color: Colors.blue,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white),
      ),
      child: Center(child: Icon(Icons.thumb_up, size: 12, color: Colors.white)),
    );
  }

  Widget makeLove() {
    return Container(
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        color: Colors.red,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white),
      ),
      child: Center(child: Icon(Icons.favorite, size: 18, color: Colors.white)),
    );
  }

  Widget makeLikeButton({required bool isActive}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.thumb_up, color: isActive ? Colors.blue : Colors.grey, size: 15,),
          SizedBox(width: 5),
          Text(
            "Like",
            style: TextStyle(color: isActive ? Colors.blue : Colors.grey, fontSize: 13,),
          ),
        ],
      ),
    );
  }

  Widget makeCommentButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.chat, color: Colors.grey, size: 15),
          SizedBox(width: 5),
          Text("Comment", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget makeShareButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.share, color: Colors.grey, size: 15),
          SizedBox(width: 5),
          Text("Share", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
