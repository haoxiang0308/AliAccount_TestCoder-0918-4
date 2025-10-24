import 'package:flutter/material.dart';

class RandomGreetingWidget extends StatelessWidget {
  const RandomGreetingWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Random Greeting'),
      ),
      body: Center(
        child: Text(
          'Hello, Flutter Developer!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}