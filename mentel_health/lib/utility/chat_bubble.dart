import 'package:flutter/material.dart';


// ---------------------- CHAT BUBBLE ----------------------
class ChatBubble extends StatelessWidget {
  final String message;
  final String time;
  final bool isSender;

  const ChatBubble(
      {super.key, required this.message, required this.time, required this.isSender});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 6),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: isSender ? Color(0xFF1E88E5) : Colors.grey[200],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment:
              isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(message,
                style: TextStyle(
                    color: isSender ? Colors.white : Colors.black87,
                    fontSize: 15)),
            SizedBox(height: 4),
            Text(time,
                style: TextStyle(
                    color: isSender
                        ? Colors.white70
                        : Colors.grey[500],
                    fontSize: 11)),
          ],
        ),
      ),
    );
  }
}




//
// ---------------------- VOICE MESSAGE WIDGET ----------------------
class VoiceMessageWidget extends StatelessWidget {
  const VoiceMessageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.play_arrow, color: Color(0xFF1E88E5)),
          Expanded(
              child: LinearProgressIndicator(
            value: 0.5,
            backgroundColor: Colors.grey[300],
            color: Color(0xFF1E88E5),
          )),
          SizedBox(width: 10),
          Text('11.04', style: TextStyle(color: Colors.grey[700])),
        ],
      ),
    );
  }
}



















