import 'package:flutter/material.dart';
import 'quote.dart';
import 'quote_card.dart';

void main() => runApp(MaterialApp(
  home: QuoteList(),
));

class QuoteList extends StatefulWidget {
  const QuoteList({super.key});

  @override
  State<QuoteList> createState() => _QuoteListState();
}

class _QuoteListState extends State<QuoteList> {

  // List<String> quotes = [
  //   'Be yourself! everyone else is already taken',
  //   'I have nothing to declare except my genius',
  //   'The truth is rarely pure and never simple',
  // ];


  List<Quote> quotes = [
    Quote(author: 'Easy Tech', text: 'Be yourself! everyone else is already taken'),
    Quote(author: 'Easy Tech', text: 'I have nothing to declare except my genius'),
    Quote(author: 'Easy Tech', text: 'The truth is rarely pure and never simple'),
  ];

  // CARD
  // Widget quoteTemplate(quote){
  //   return QuoteCard(quote: quote);
  // }

  


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('EasyTech Quote'),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
        child: Text('Click me'),
      ),
      // body: Column(
      body: ListView(
        // children: quotes.map((quote) => Text('${quote.text} - ${quote.author}')).toList(),

        // CARD
        // children: quotes.map((quote) => quoteTemplate(quote)).toList(),
        children: quotes.map((quote) => QuoteCard(
          quote: quote,
          delete: () {
            setState(() {
              quotes.remove(quote);
            });
          }
         
        )).toList(),
      ),
    );
  }
}






