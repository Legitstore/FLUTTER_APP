// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         // This is the theme of your application.
//         //
//         // TRY THIS: Try running your application with "flutter run". You'll see
//         // the application has a purple toolbar. Then, without quitting the app,
//         // try changing the seedColor in the colorScheme below to Colors.green
//         // and then invoke "hot reload" (save your changes or press the "hot
//         // reload" button in a Flutter-supported IDE, or press "r" if you used
//         // the command line to start the app).
//         //
//         // Notice that the counter didn't reset back to zero; the application
//         // state is not lost during the reload. To reset the state, use hot
//         // restart instead.
//         //
//         // This works for code too, not just values: Most code changes can be
//         // tested with just a hot reload.
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.

//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".

//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

//   void _incrementCounter() {
//     setState(() {
//       // This call to setState tells the Flutter framework that something has
//       // changed in this State, which causes it to rerun the build method below
//       // so that the display can reflect the updated values. If we changed
//       // _counter without calling setState(), then the build method would not be
//       // called again, and so nothing would appear to happen.
//       _counter++;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//       appBar: AppBar(
//         // TRY THIS: Try changing the color here to a specific color (to
//         // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
//         // change color while the other colors stay the same.
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         // Here we take the value from the MyHomePage object that was created by
//         // the App.build method, and use it to set our appbar title.
//         title: Text(widget.title),
//       ),
//       body: Center(
//         // Center is a layout widget. It takes a single child and positions it
//         // in the middle of the parent.
//         child: Column(
//           // Column is also a layout widget. It takes a list of children and
//           // arranges them vertically. By default, it sizes itself to fit its
//           // children horizontally, and tries to be as tall as its parent.
//           //
//           // Column has various properties to control how it sizes itself and
//           // how it positions its children. Here we use mainAxisAlignment to
//           // center the children vertically; the main axis here is the vertical
//           // axis because Columns are vertical (the cross axis would be
//           // horizontal).
//           //
//           // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
//           // action in the IDE, or press "p" in the console), to see the
//           // wireframe for each widget.
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ), // This trailing comma makes auto-formatting nicer for build methods.
//     );
//   }
// }

// import 'package:flutter/material.dart';

// // x_feed_flutter_main.dart
// // Updated to include Sidebar (Drawer) accessible by swiping from the left or tapping avatar.

// void main() => runApp(MyApp());

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'X-like Feed (Flutter)',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         scaffoldBackgroundColor: Colors.white,
//         visualDensity: VisualDensity.adaptivePlatformDensity,
//       ),
//       home: HomeFeedPage(),
//     );
//   }
// }

// class HomeFeedPage extends StatefulWidget {
//   @override
//   _HomeFeedPageState createState() => _HomeFeedPageState();
// }

// class _HomeFeedPageState extends State<HomeFeedPage> {
//   int _selectedBottomIndex = 0;
//   final tabs = ['For you', 'Following', 'All'];

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: tabs.length,
//       child: Scaffold(
//         drawer: _buildSideDrawer(),
//         appBar: AppBar(
//           elevation: 1,
//           backgroundColor: Colors.white,
//           foregroundColor: Colors.black87,
//           leading: Builder(
//             builder: (context) => Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: GestureDetector(
//                 onTap: () => Scaffold.of(context).openDrawer(),
//                 child: CircleAvatar(
//                   radius: 18,
//                   backgroundColor: Colors.blueGrey.shade50,
//                   child: Text('U', style: TextStyle(fontWeight: FontWeight.bold)),
//                 ),
//               ),
//             ),
//           ),
//           title: Text('X', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
//           centerTitle: true,
//           actions: [
//             IconButton(
//               icon: Icon(Icons.search),
//               onPressed: () {},
//               tooltip: 'Search',
//             ),
//             IconButton(
//               icon: Icon(Icons.more_vert),
//               onPressed: () {},
//               tooltip: 'More',
//             ),
//           ],
//           bottom: PreferredSize(
//             preferredSize: Size.fromHeight(48),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: TabBar(
//                 isScrollable: true,
//                 labelColor: Colors.black,
//                 unselectedLabelColor: Colors.grey.shade600,
//                 indicatorSize: TabBarIndicatorSize.label,
//                 indicatorColor: Colors.blue,
//                 labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                 tabs: tabs.map((t) => Tab(text: t)).toList(),
//               ),
//             ),
//           ),
//         ),
//         body: TabBarView(
//           children: tabs.map((tab) => FeedList(tab: tab)).toList(),
//         ),
//         bottomNavigationBar: _buildBottomBar(),
//         floatingActionButton: FloatingActionButton(
//           onPressed: () {},
//           child: Icon(Icons.add, size: 28),
//           tooltip: 'Compose',
//         ),
//       ),
//     );
//   }

//   Widget _buildBottomBar() {
//     return BottomNavigationBar(
//       type: BottomNavigationBarType.fixed,
//       currentIndex: _selectedBottomIndex,
//       onTap: (i) => setState(() => _selectedBottomIndex = i),
//       showSelectedLabels: true,
//       showUnselectedLabels: true,
//       items: [
//         BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//         BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
//         BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifications'),
//         BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: 'Messages'),
//         BottomNavigationBarItem(
//           icon: CircleAvatar(radius: 12, child: Text('U', style: TextStyle(fontSize: 12))),
//           label: 'Profile',
//         ),
//       ],
//     );
//   }

//   Widget _buildSideDrawer() {
//     return Drawer(
//       child: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 children: [
//                   CircleAvatar(radius: 28, child: Text('U')),
//                   SizedBox(width: 12),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text('User Name', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                       Text('@username', style: TextStyle(color: Colors.grey)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Divider(),
//             ListTile(leading: Icon(Icons.person), title: Text('Profile'), onTap: () {}),
//             ListTile(leading: Icon(Icons.list), title: Text('Lists'), onTap: () {}),
//             ListTile(leading: Icon(Icons.bookmark), title: Text('Bookmarks'), onTap: () {}),
//             ListTile(leading: Icon(Icons.flash_on), title: Text('Moments'), onTap: () {}),
//             Divider(),
//             ListTile(leading: Icon(Icons.settings), title: Text('Settings & privacy'), onTap: () {}),
//             ListTile(leading: Icon(Icons.help_outline), title: Text('Help Center'), onTap: () {}),
//             Spacer(),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Text('© 2025 X Corp', style: TextStyle(color: Colors.grey, fontSize: 12)),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ---------------------- Feed & Tweet Widgets ----------------------

// class FeedList extends StatelessWidget {
//   final String tab;
//   const FeedList({required this.tab});

//   @override
//   Widget build(BuildContext context) {
//     final tweets = List.generate(12, (i) => Tweet(
//       name: 'User ${i + 1}',
//       handle: '@user${i + 1}',
//       time: '${1 + i}h',
//       content: 'This is a clean, professional sample post for the "$tab" timeline. Use this structure as a template for real data. You can include long text, links, and images. #flutter',
//       likes: i * 7,
//       retweets: i * 3,
//       replies: i * 2,
//     ));

//     return RefreshIndicator(
//       onRefresh: () async {
//         await Future.delayed(Duration(milliseconds: 700));
//       },
//       child: ListView.separated(
//         physics: AlwaysScrollableScrollPhysics(),
//         itemCount: tweets.length + 1,
//         separatorBuilder: (_, __) => Divider(height: 1),
//         itemBuilder: (context, index) {
//           if (index == 0) {
//             return _FeedHeader();
//           }
//           final t = tweets[index - 1];
//           return TweetCard(tweet: t);
//         },
//       ),
//     );
//   }
// }

// class _FeedHeader extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12.0),
//       child: Row(
//         children: [
//           SizedBox(width: 16),
//           Icon(Icons.trending_up, color: Colors.blue),
//           SizedBox(width: 12),
//           Expanded(child: Text('Top trends for you', style: TextStyle(fontWeight: FontWeight.w600))),
//           SizedBox(width: 16),
//         ],
//       ),
//     );
//   }
// }

// class Tweet {
//   final String name;
//   final String handle;
//   final String time;
//   final String content;
//   final int likes;
//   final int retweets;
//   final int replies;
//   Tweet({
//     required this.name,
//     required this.handle,
//     required this.time,
//     required this.content,
//     this.likes = 0,
//     this.retweets = 0,
//     this.replies = 0,
//   });
// }

// class TweetCard extends StatelessWidget {
//   final Tweet tweet;
//   const TweetCard({required this.tweet});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {},
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CircleAvatar(radius: 20, child: Text(tweet.name[0])),
//             SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                         child: RichText(
//                           text: TextSpan(
//                             style: TextStyle(color: Colors.black87, fontSize: 15),
//                             children: [
//                               TextSpan(text: tweet.name, style: TextStyle(fontWeight: FontWeight.bold)),
//                               TextSpan(text: '  ${tweet.handle}  ·  ${tweet.time}', style: TextStyle(color: Colors.grey)),
//                             ],
//                           ),
//                         ),
//                       ),
//                       IconButton(icon: Icon(Icons.more_horiz), onPressed: () {}),
//                     ],
//                   ),
//                   SizedBox(height: 6),
//                   Text(tweet.content, style: TextStyle(height: 1.35)),
//                   SizedBox(height: 10),
//                   Container(
//                     height: 180,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade200,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Center(child: Icon(Icons.image, size: 48, color: Colors.grey.shade400)),
//                   ),
//                   SizedBox(height: 10),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       _IconCount(icon: Icons.chat_bubble_outline, count: tweet.replies),
//                       _IconCount(icon: Icons.repeat, count: tweet.retweets),
//                       _IconCount(icon: Icons.favorite_border, count: tweet.likes),
//                       IconButton(icon: Icon(Icons.share_outlined), onPressed: () {}),
//                     ],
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

// class _IconCount extends StatelessWidget {
//   final IconData icon;
//   final int count;
//   const _IconCount({required this.icon, required this.count});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         IconButton(icon: Icon(icon, size: 20), onPressed: () {}),
//         if (count > 0)
//           Text(count.toString(), style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
//       ],
//     );
//   }
// }

// // End of file

import 'package:flutter/material.dart';

// x_feed_flutter_main.dart
// Updated to include Sidebar (Drawer) + dynamic media layout (1, 2, 3, 4 images)
// Similar to Twitter/X feed image grid styles.

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'X-like Feed (Flutter)',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: HomeFeedPage(),
    );
  }
}

class HomeFeedPage extends StatefulWidget {
  const HomeFeedPage({super.key});

  @override
  _HomeFeedPageState createState() => _HomeFeedPageState();
}

class _HomeFeedPageState extends State<HomeFeedPage> {
  int _selectedBottomIndex = 0;
  final tabs = ['For you', 'Following', 'All', 'Sports', 'News'];
  // final tabs = ['For you', 'Following', 'All'];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        drawer: _buildSideDrawer(),
        appBar: AppBar(
          elevation: 1,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          leading: Builder(
            builder: (context) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () => Scaffold.of(context).openDrawer(),
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.blueGrey.shade50,
                  child: Text(
                    'U',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
          title: Text(
            'X',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(Icons.search),
              onPressed: () {},
              tooltip: 'Search',
            ),
            IconButton(
              icon: Icon(Icons.more_vert),
              onPressed: () {},
              tooltip: 'More',
            ),
          ],
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(48),

            child: Align(
              alignment: Alignment.centerLeft,
              child: TabBar(
                // isScrollable: true,
                isScrollable: tabs.length > 2, // scroll only if more than 2
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey.shade600,
                indicatorSize: TabBarIndicatorSize.tab,
                // indicatorSize: TabBarIndicatorSize.label,
                indicatorColor: Colors.blue,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                // tabs: tabs.map((t) => Tab(text: t)).toList(),
                tabs: tabs.map((t) {
                  return tabs.length <= 2
                      ? Expanded(
                          // stretch evenly if only 2
                          child: Tab(text: t),
                        )
                      : Tab(text: t); // normal tab if scrollable
                }).toList(),
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: tabs.map((tab) => FeedList(tab: tab)).toList(),
        ),
        bottomNavigationBar: _buildBottomBar(),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          tooltip: 'Compose',
          child: Icon(Icons.add, size: 28),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _selectedBottomIndex,
      onTap: (i) => setState(() => _selectedBottomIndex = i),
      showSelectedLabels: true,
      showUnselectedLabels: true,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications),
          label: 'Notifications',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.mail_outline),
          label: 'Messages',
        ),
        BottomNavigationBarItem(
          icon: CircleAvatar(
            radius: 12,
            child: Text('U', style: TextStyle(fontSize: 12)),
          ),
          label: 'Profile',
        ),
      ],
    );
  }

  Widget _buildSideDrawer() {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  CircleAvatar(radius: 28, child: Text('U')),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'User Name',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text('@username', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ],
              ),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.list),
              title: Text('Lists'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.bookmark),
              title: Text('Bookmarks'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.flash_on),
              title: Text('Moments'),
              onTap: () {},
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings & privacy'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.help_outline),
              title: Text('Help Center'),
              onTap: () {},
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                '© 2025 X Corp',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------- Feed & Tweet Widgets ----------------------

class FeedList extends StatelessWidget {
  final String tab;
  const FeedList({super.key, required this.tab});

  @override
  Widget build(BuildContext context) {
    final tweets = List.generate(
      6,
      (i) => Tweet(
        name: 'User ${i + 1}',
        handle: '@user${i + 1}',
        time: '${1 + i}h',
        content:
            'This is a sample post for the "$tab" timeline. It includes dynamic media layouts.',
        likes: i * 7,
        retweets: i * 3,
        replies: i * 2,
        images: _sampleImages(i),
      ),
    );

    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(Duration(milliseconds: 700));
      },
      child: ListView.separated(
        physics: AlwaysScrollableScrollPhysics(),
        itemCount: tweets.length + 1,
        separatorBuilder: (_, __) => Divider(height: 1),
        itemBuilder: (context, index) {
          if (index == 0) {
            return _FeedHeader();
          }
          final t = tweets[index - 1];
          return TweetCard(tweet: t);
        },
      ),
    );
  }

  List<String> _sampleImages(int i) {
    if (i == 1) return ['img1', 'img2'];
    if (i == 2) return ['img1', 'img2', 'img3'];
    if (i == 3) return ['img1', 'img2', 'img3', 'img4'];
    return [];
  }
}

class _FeedHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        children: [
          SizedBox(width: 16),
          Icon(Icons.trending_up, color: Colors.blue),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Top trends for you',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
    );
  }
}

class Tweet {
  final String name;
  final String handle;
  final String time;
  final String content;
  final int likes;
  final int retweets;
  final int replies;
  final List<String> images;
  Tweet({
    required this.name,
    required this.handle,
    required this.time,
    required this.content,
    this.likes = 0,
    this.retweets = 0,
    this.replies = 0,
    this.images = const [],
  });
}

class TweetCard extends StatelessWidget {
  final Tweet tweet;
  const TweetCard({super.key, required this.tweet});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(radius: 20, child: Text(tweet.name[0])),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 15,
                            ),
                            children: [
                              TextSpan(
                                text: tweet.name,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text: '  ${tweet.handle}  ·  ${tweet.time}',
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.more_horiz),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  SizedBox(height: 6),
                  Text(tweet.content, style: TextStyle(height: 1.35)),
                  if (tweet.images.isNotEmpty) ...[
                    SizedBox(height: 10),
                    _buildMediaLayout(tweet.images),
                  ],
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _IconCount(
                        icon: Icons.chat_bubble_outline,
                        count: tweet.replies,
                      ),
                      _IconCount(icon: Icons.repeat, count: tweet.retweets),
                      _IconCount(
                        icon: Icons.favorite_border,
                        count: tweet.likes,
                      ),
                      IconButton(
                        icon: Icon(Icons.share_outlined),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaLayout(List<String> images) {
    if (images.length == 1) {
      return _mediaBox(height: 180);
    } else if (images.length == 2) {
      return Row(
        children: [
          Expanded(child: _mediaBox(height: 180)),
          SizedBox(width: 4),
          Expanded(child: _mediaBox(height: 180)),
        ],
      );
    } else if (images.length == 3) {
      return Row(
        children: [
          Expanded(child: _mediaBox(height: 180)),
          SizedBox(width: 4),
          Expanded(
            child: Column(
              children: [
                _mediaBox(height: 88),
                SizedBox(height: 4),
                _mediaBox(height: 88),
              ],
            ),
          ),
        ],
      );
    } else if (images.length >= 4) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(child: _mediaBox(height: 120)),
              SizedBox(width: 4),
              Expanded(child: _mediaBox(height: 120)),
            ],
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Expanded(child: _mediaBox(height: 120)),
              SizedBox(width: 4),
              Expanded(child: _mediaBox(height: 120)),
            ],
          ),
        ],
      );
    }
    return SizedBox();
  }

  Widget _mediaBox({double height = 100}) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Icon(Icons.image, size: 40, color: Colors.grey.shade400),
      ),
    );
  }
}

class _IconCount extends StatelessWidget {
  final IconData icon;
  final int count;
  const _IconCount({required this.icon, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(icon: Icon(icon, size: 20), onPressed: () {}),
        if (count > 0)
          Text(
            count.toString(),
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
      ],
    );
  }
}

// End of file









// import 'package:flutter/material.dart';

// x_feed_flutter_main.dart
// Updated with proper rounded corners only on outer edges of image grids and drawer opens by swipe as well.

// void main() => runApp(MyApp());

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'X-like Feed (Flutter)',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         scaffoldBackgroundColor: Colors.white,
//         visualDensity: VisualDensity.adaptivePlatformDensity,
//       ),
//       home: HomeFeedPage(),
//     );
//   }
// }

// class HomeFeedPage extends StatefulWidget {
//   @override
//   _HomeFeedPageState createState() => _HomeFeedPageState();
// }

// class _HomeFeedPageState extends State<HomeFeedPage> {
//   int _selectedBottomIndex = 0;
//   final tabs = ['For you', 'Following', 'All'];

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: tabs.length,
//       child: Scaffold(
//         drawer: _buildSideDrawer(),
//         appBar: AppBar(
//           elevation: 1,
//           backgroundColor: Colors.white,
//           foregroundColor: Colors.black87,
//           leading: Builder(
//             builder: (context) => Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: GestureDetector(
//                 onTap: () => Scaffold.of(context).openDrawer(),
//                 child: CircleAvatar(
//                   radius: 18,
//                   backgroundColor: Colors.blueGrey.shade50,
//                   child: Text('U', style: TextStyle(fontWeight: FontWeight.bold)),
//                 ),
//               ),
//             ),
//           ),
//           title: Text('X', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
//           centerTitle: true,
//           actions: [
//             IconButton(
//               icon: Icon(Icons.search),
//               onPressed: () {},
//               tooltip: 'Search',
//             ),
//             IconButton(
//               icon: Icon(Icons.more_vert),
//               onPressed: () {},
//               tooltip: 'More',
//             ),
//           ],
//           bottom: PreferredSize(
//             preferredSize: Size.fromHeight(48),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: TabBar(
//                 isScrollable: true,
//                 labelColor: Colors.black,
//                 unselectedLabelColor: Colors.grey.shade600,
//                 indicatorSize: TabBarIndicatorSize.label,
//                 indicatorColor: Colors.blue,
//                 labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                 tabs: tabs.map((t) => Tab(text: t)).toList(),
//               ),
//             ),
//           ),
//         ),
//         body: TabBarView(
//           children: tabs.map((tab) => FeedList(tab: tab)).toList(),
//         ),
//         bottomNavigationBar: _buildBottomBar(),
//         floatingActionButton: FloatingActionButton(
//           onPressed: () {},
//           child: Icon(Icons.add, size: 28),
//           tooltip: 'Compose',
//         ),
//       ),
//     );
//   }

//   Widget _buildBottomBar() {
//     return BottomNavigationBar(
//       type: BottomNavigationBarType.fixed,
//       currentIndex: _selectedBottomIndex,
//       onTap: (i) => setState(() => _selectedBottomIndex = i),
//       showSelectedLabels: true,
//       showUnselectedLabels: true,
//       items: [
//         BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//         BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
//         BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifications'),
//         BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: 'Messages'),
//         BottomNavigationBarItem(
//           icon: CircleAvatar(radius: 12, child: Text('U', style: TextStyle(fontSize: 12))),
//           label: 'Profile',
//         ),
//       ],
//     );
//   }

//   Widget _buildSideDrawer() {
//     return Drawer(
//       child: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 children: [
//                   CircleAvatar(radius: 28, child: Text('U')),
//                   SizedBox(width: 12),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text('User Name', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                       Text('@username', style: TextStyle(color: Colors.grey)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Divider(),
//             ListTile(leading: Icon(Icons.person), title: Text('Profile'), onTap: () {}),
//             ListTile(leading: Icon(Icons.list), title: Text('Lists'), onTap: () {}),
//             ListTile(leading: Icon(Icons.bookmark), title: Text('Bookmarks'), onTap: () {}),
//             ListTile(leading: Icon(Icons.flash_on), title: Text('Moments'), onTap: () {}),
//             Divider(),
//             ListTile(leading: Icon(Icons.settings), title: Text('Settings & privacy'), onTap: () {}),
//             ListTile(leading: Icon(Icons.help_outline), title: Text('Help Center'), onTap: () {}),
//             Spacer(),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Text('© 2025 X Corp', style: TextStyle(color: Colors.grey, fontSize: 12)),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// ---------------------- Feed & Tweet Widgets ----------------------

// class FeedList extends StatelessWidget {
//   final String tab;
//   const FeedList({required this.tab});

//   @override
//   Widget build(BuildContext context) {
//     final tweets = List.generate(4, (i) => Tweet(
//       name: 'User ${i + 1}',
//       handle: '@user${i + 1}',
//       time: '${1 + i}h',
//       content: 'This is a sample post with images on the "$tab" timeline.',
//       // media: List.generate(i + 1, (j) => 'https://i.pravatar.cc/150?img=12${j + 1}'),
//       media: List.generate(
//         i + 1,
//         (j) => 'https://i.pravatar.cc/300?img=${j + 1}',
//       ),

//       // media: List.generate(i + 1, (j) => 'https://via.placeholder.com/300x200?text=Image+${j + 1}'),
//       likes: i * 7,
//       retweets: i * 3,
//       replies: i * 2,
//     ));

//     return RefreshIndicator(
//       onRefresh: () async {
//         await Future.delayed(Duration(milliseconds: 700));
//       },
//       child: ListView.separated(
//         physics: AlwaysScrollableScrollPhysics(),
//         itemCount: tweets.length + 1,
//         separatorBuilder: (_, __) => Divider(height: 1),
//         itemBuilder: (context, index) {
//           if (index == 0) {
//             return _FeedHeader();
//           }
//           final t = tweets[index - 1];
//           return TweetCard(tweet: t);
//         },
//       ),
//     );
//   }
// }

// class _FeedHeader extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12.0),
//       child: Row(
//         children: [
//           SizedBox(width: 16),
//           Icon(Icons.trending_up, color: Colors.blue),
//           SizedBox(width: 12),
//           Expanded(child: Text('Top trends for you', style: TextStyle(fontWeight: FontWeight.w600))),
//           SizedBox(width: 16),
//         ],
//       ),
//     );
//   }
// }

// class Tweet {
//   final String name;
//   final String handle;
//   final String time;
//   final String content;
//   final int likes;
//   final int retweets;
//   final int replies;
//   final List<String>? media;
//   Tweet({
//     required this.name,
//     required this.handle,
//     required this.time,
//     required this.content,
//     this.likes = 0,
//     this.retweets = 0,
//     this.replies = 0,
//     this.media,
//   });
// }

// class TweetCard extends StatelessWidget {
//   final Tweet tweet;
//   const TweetCard({required this.tweet});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {},
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CircleAvatar(radius: 20, child: Text(tweet.name[0])),
//             SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                         child: RichText(
//                           text: TextSpan(
//                             style: TextStyle(color: Colors.black87, fontSize: 15),
//                             children: [
//                               TextSpan(text: tweet.name, style: TextStyle(fontWeight: FontWeight.bold)),
//                               TextSpan(text: '  ${tweet.handle}  ·  ${tweet.time}', style: TextStyle(color: Colors.grey)),
//                             ],
//                           ),
//                         ),
//                       ),
//                       IconButton(icon: Icon(Icons.more_horiz), onPressed: () {}),
//                     ],
//                   ),
//                   SizedBox(height: 6),
//                   Text(tweet.content, style: TextStyle(height: 1.35)),
//                   if (tweet.media != null && tweet.media!.isNotEmpty) ...[
//                     SizedBox(height: 10),
//                     _MediaGrid(media: tweet.media!),
//                   ],
//                   SizedBox(height: 10),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       _IconCount(icon: Icons.chat_bubble_outline, count: tweet.replies),
//                       _IconCount(icon: Icons.repeat, count: tweet.retweets),
//                       _IconCount(icon: Icons.favorite_border, count: tweet.likes),
//                       IconButton(icon: Icon(Icons.share_outlined), onPressed: () {}),
//                     ],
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

// class _MediaGrid extends StatelessWidget {
//   final List<String> media;
//   const _MediaGrid({required this.media});

//   @override
//   Widget build(BuildContext context) {
//     final count = media.length;
//     if (count == 1) return _roundedImage(media[0], BorderRadius.circular(16));
//     if (count == 2) {
//       return Row(
//         children: [
//           Expanded(child: _roundedImage(media[0], BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)))),
//           SizedBox(width: 2),
//           Expanded(child: _roundedImage(media[1], BorderRadius.only(topRight: Radius.circular(16), bottomRight: Radius.circular(16)))),
//         ],
//       );
//     }
//     if (count == 3) {
//       return Row(
//         children: [
//           Expanded(child: _roundedImage(media[0], BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)))),
//           SizedBox(width: 2),
//           Expanded(
//             child: Column(
//               children: [
//                 _roundedImage(media[1], BorderRadius.only(topRight: Radius.circular(16))),
//                 SizedBox(height: 2),
//                 _roundedImage(media[2], BorderRadius.only(bottomRight: Radius.circular(16))),
//               ],
//             ),
//           ),
//         ],
//       );
//     }
//     if (count >= 4) {
//       return Column(
//         children: [
//           Row(
//             children: [
//               Expanded(child: _roundedImage(media[0], BorderRadius.only(topLeft: Radius.circular(16)))),
//               SizedBox(width: 2),
//               Expanded(child: _roundedImage(media[1], BorderRadius.only(topRight: Radius.circular(16)))),
//             ],
//           ),
//           SizedBox(height: 2),
//           Row(
//             children: [
//               Expanded(child: _roundedImage(media[2], BorderRadius.only(bottomLeft: Radius.circular(16)))),
//               SizedBox(width: 2),
//               Expanded(child: _roundedImage(media[3], BorderRadius.only(bottomRight: Radius.circular(16)))),
//             ],
//           ),
//         ],
//       );
//     }
//     return SizedBox();
//   }

//   Widget _roundedImage(String url, BorderRadius radius) {
//     return ClipRRect(
//       borderRadius: radius,
//       child: Image.network(url, fit: BoxFit.cover, height: 180, width: double.infinity),
//     );
//   }
// }

// class _IconCount extends StatelessWidget {
//   final IconData icon;
//   final int count;
//   const _IconCount({required this.icon, required this.count});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         IconButton(icon: Icon(icon, size: 20), onPressed: () {}),
//         if (count > 0)
//           Text(count.toString(), style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
//       ],
//     );
//   }
// }

// // End of file










