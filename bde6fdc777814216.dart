import 'package:flutter/material.dart';

class GreetingWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Greeting App'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Hello!',
              style: TextStyle(
                fontSize: 32.0,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Welcome to Flutter',
              style: TextStyle(
                fontSize: 24.0,
                fontStyle: FontStyle.italic,
                color: Colors.purple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Main function to run the app (uncomment if needed to run as standalone)
/*
void main() {
  runApp(
    MaterialApp(
      home: GreetingWidget(),
      debugShowCheckedModeBanner: false,
    ),
  );
}
*/