import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:new_mental_wellness_ui/widgets/constants.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ChatBubble extends StatefulWidget {
  const ChatBubble({super.key});

  @override
  State<ChatBubble> createState() => _ChatBubbleState();
}

class _ChatBubbleState extends State<ChatBubble> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Column(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kDefaultPadding + 5,
                vertical: kDefaultPadding,
              ),
                  
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: kPrimaryLightColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            MdiIcons.arrowLeft,
                            color: kWhiteColor,
                            size: 18,
                          ),
                        ),
                      ),
                  
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Bobby Singer",
                            style: TextStyle(
                              color: kWhiteColor,
                              // fontWeight: FontWeight.bold,
                              fontSize: 13,
                              letterSpacing: 1.5,
                            ),
                          ),
                  
                          Text(
                            "Online",
                            style: TextStyle(
                              color: kWhiteColor.withOpacity(.5),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                  
                      Container(
                        // padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: kPrimaryLightColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            MdiIcons.phoneInTalkOutline,
                            color: kWhiteColor,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          SizedBox(height: 15),
      
          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                left: kDefaultPadding,
                right: kDefaultPadding,
                top: kDefaultPadding / 3,
                bottom: 30,
              ),
      
              decoration: BoxDecoration(
                color: kWhiteColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
      
              child: Stack(
                children: [
                  // ? CONVERSATION LIST
                  Padding(
                    padding: const EdgeInsets.only(bottom: 80),
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        SizedBox(height: 15),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              // bubble will expand based on text, but not exceed 70% screen width
                              maxWidth:
                                  MediaQuery.of(context).size.width * 10,
                            ),
                  
                            child: Container(
                              margin: EdgeInsets.only(bottom: 12),
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 15,
                              ),
                              decoration: BoxDecoration(
                                color: kPrimaryColor.withOpacity(.1),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                  bottomRight: Radius.circular(12),
                                ),
                              ),
                  
                              child: Row(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize
                                    .min, // IMPORTANT: bubble wraps content
                                children: [
                                  Flexible(
                                    child: Text(
                                      "Hi jason how are you?",
                                      style: TextStyle(
                                        color: kOffBlackColor,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "11:04",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: kOffBlackColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                  
                        Align(
                          alignment: Alignment.centerRight,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              // bubble will expand based on text, but not exceed 70% screen width
                              maxWidth:
                                  MediaQuery.of(context).size.width * 10,
                            ),
                  
                            child: Container(
                              margin: EdgeInsets.only(bottom: 12),
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 15,
                              ),
                              decoration: BoxDecoration(
                                color: kPrimaryColor,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                  bottomLeft: Radius.circular(12),
                                ),
                              ),
                  
                              child: Row(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize
                                    .min, // IMPORTANT: bubble wraps content
                                children: [
                                  Flexible(
                                    child: Text(
                                      "I'm good, thanks! how are you?",
                                      style: TextStyle(
                                        color: kWhiteColor,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "11:04",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: kWhiteColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                  
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              // bubble will expand based on text, but not exceed 70% screen width
                              maxWidth:
                                  MediaQuery.of(context).size.width * 10,
                            ),
                  
                            child: Container(
                              margin: EdgeInsets.only(bottom: 12),
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 15,
                              ),
                              decoration: BoxDecoration(
                                color: kPrimaryColor.withOpacity(.1),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                  bottomRight: Radius.circular(12),
                                ),
                              ),
                  
                              child: Row(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize
                                    .min, // IMPORTANT: bubble wraps content
                                children: [
                                  Flexible(
                                    child: Text(
                                      "I'm great, are you free today? ",
                                      style: TextStyle(
                                        color: kOffBlackColor,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "11:04",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: kOffBlackColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                  
                        SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              // bubble will expand based on text, but not exceed 70% screen width
                              maxWidth:
                                  MediaQuery.of(context).size.width * 10,
                            ),
                  
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  margin: EdgeInsets.only(bottom: 10),
                                  height: 3,
                                  width: 120,
                                  decoration: BoxDecoration(
                                    color: kPrimaryColor.withOpacity(.1),
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.only(bottom: 10),
                                  // height: 3,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 3,
                                  ),
                                  // width: 50,
                                  decoration: BoxDecoration(
                                    color: kPrimaryColor.withOpacity(.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text("Today"),
                                ),
                  
                                Container(
                                  margin: EdgeInsets.only(bottom: 10),
                                  height: 3,
                                  width: 120,
                                  decoration: BoxDecoration(
                                    color: kPrimaryColor.withOpacity(.1),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                  
                        Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                            margin: EdgeInsets.only(bottom: 12),
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 15,
                            ),
                            decoration: BoxDecoration(
                              color: kPrimaryColor,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12),
                                bottomLeft: Radius.circular(12),
                              ),
                            ),
                  
                            child: Row(
                              children: [
                                Icon(MdiIcons.play, color: kWhiteColor),
                  
                                Expanded(
                                  child: LinearProgressIndicator(
                                    value: 0.5,
                                    backgroundColor: kTextColor,
                                    color: kPrimaryLightColor,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  '11:04',
                                  style: TextStyle(color: kWhiteColor),
                                ),
                              ],
                            ),
                          ),
                        ),
                  
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              // bubble will expand based on text, but not exceed 70% screen width
                              maxWidth:
                                  MediaQuery.of(context).size.width * 10,
                            ),
                  
                            child: Container(
                              margin: EdgeInsets.only(bottom: 5),
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 15,
                              ),
                              decoration: BoxDecoration(
                                color: kPrimaryColor.withOpacity(.1),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                  bottomRight: Radius.circular(12),
                                ),
                              ),
                  
                              child: Row(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize
                                    .min, // IMPORTANT: bubble wraps content
                                children: [
                                  Flexible(
                                    child: Text(
                                      "😀😀😀😀",
                                      style: TextStyle(
                                        color: kOffBlackColor,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "11:04",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: kOffBlackColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                  
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              // bubble will expand based on text, but not exceed 70% screen width
                              maxWidth:
                                  MediaQuery.of(context).size.width * 10,
                            ),
                  
                            child: Container(
                              margin: EdgeInsets.only(bottom: 12),
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 15,
                              ),
                  
                              child: Row(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize
                                    .min, // IMPORTANT: bubble wraps content
                                children: [
                                  Flexible(
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Bobby ',
                                            style: TextStyle(
                                              color: kOffBlackColor,
                                            ),
                                          ),
                  
                                          TextSpan(
                                            text: 'is typing ...',
                                            style: TextStyle(
                                              color: kOffBlackColor.withOpacity(.5)
                                            )
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
      
      
                        Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                            margin: EdgeInsets.only(bottom: 12),
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 15,
                            ),
                            decoration: BoxDecoration(
                              color: kPrimaryColor,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12),
                                bottomLeft: Radius.circular(12),
                              ),
                            ),
                  
                            child: Row(
                              children: [
                                Icon(MdiIcons.play, color: kWhiteColor),
                  
                                Expanded(
                                  child: LinearProgressIndicator(
                                    value: 0.5,
                                    backgroundColor: kTextColor,
                                    color: kPrimaryLightColor,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  '11:04',
                                  style: TextStyle(color: kWhiteColor),
                                ),
                              ],
                            ),
                          ),
                        ),
                  
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              // bubble will expand based on text, but not exceed 70% screen width
                              maxWidth:
                                  MediaQuery.of(context).size.width * 10,
                            ),
                  
                            child: Container(
                              margin: EdgeInsets.only(bottom: 5),
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 15,
                              ),
                              decoration: BoxDecoration(
                                color: kPrimaryColor.withOpacity(.1),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                  bottomRight: Radius.circular(12),
                                ),
                              ),
                  
                              child: Row(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize
                                    .min, // IMPORTANT: bubble wraps content
                                children: [
                                  Flexible(
                                    child: Text(
                                      "😀😀😀😀",
                                      style: TextStyle(
                                        color: kOffBlackColor,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "11:04",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: kOffBlackColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                  
                      
                      ],
                    ),
                  ),
      
                  // ? MESSAGE INPUT FIELD
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 0),
                      child: Row(
                        children: [
                          /// 📝 Input Field Container
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: kPrimaryColor.withOpacity(.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  /// Text Field
                                  Expanded(
                                    child: TextField(
                                      style: TextStyle(
                                        color: kOffBlackColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: 'Write a message...',
                                        hintStyle: TextStyle(
                                          color: kOffBlackColor.withOpacity(.5),
                                          fontSize: 14,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
      
                                  /// 🖼️ Image Icon
                                  Icon(
                                    PhosphorIcons.image(),
                                    color: kPrimaryColor.withOpacity(.4),
                                  ),
                                ],
                              ),
                            ),
                          ),
      
                          SizedBox(width: 10),
      
                          /// 🎤 Mic Icon in standalone colored container
                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: kPrimaryColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              MdiIcons.microphone,
                              color: kWhiteColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                
                
                ],
              ),
            
            ),
          ),
        ],
      ),
    );
  }
}
