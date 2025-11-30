import 'package:flutter/material.dart';
import 'package:mentel_health/utility/chat_bubble.dart';


// --------------------------------------------------------------
// CHAT PAGE
// --------------------------------------------------------------
class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1E88E5),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: const [
                  Icon(Icons.arrow_back_ios, color: Colors.white),
                  SizedBox(width: 10),
                  CircleAvatar(
                    backgroundColor: Colors.white24,
                    radius: 22,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Bobby Singer',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18)),
                      Text('Online',
                          style: TextStyle(color: Colors.white70, fontSize: 14)),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.call, color: Colors.white),
                ],
              ),
            ),

            // Chat area
            Expanded(
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ChatBubble(
                        message: 'Hi Jason! how are you?',
                        time: '11.04',
                        isSender: true,
                      ),
                      ChatBubble(
                        message: 'I’m good, thanks! how are you?',
                        time: '11.04',
                        isSender: false,
                      ),
                      ChatBubble(
                        message: 'I’m great, are you free today?',
                        time: '11.04',
                        isSender: true,
                      ),
                      SizedBox(height: 20),
                      VoiceMessageWidget(),
                      SizedBox(height: 10),
                      Text('😄😄😄', style: TextStyle(fontSize: 24)),
                    ],
                  ),
                ),
              ),
            ),

            // Message input field
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Write a message...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  CircleAvatar(
                    backgroundColor: Color(0xFF1E88E5),
                    child: Icon(Icons.mic, color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


































