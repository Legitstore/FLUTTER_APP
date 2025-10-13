import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: HomePage(),));


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
        title: Text("Home Page",),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          
          Center(
            child: Text(
              'Home screen',
              style: TextStyle(fontSize: 25),
            ),
          )          
        ],
      ),
    );
  }
}