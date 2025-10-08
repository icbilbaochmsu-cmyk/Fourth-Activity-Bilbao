import 'package:flutter/material.dart';
import 'screen_b.dart';

class ScreenA extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Screen A'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.looks_one,
              size: 100,
              color: Colors.blueGrey,
            ),
            SizedBox(height: 20),
            Text(
              'This is Screen A',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Using Navigator.push() - adds to stack
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ScreenB()),
                );
              },
              child: Text('Navigate to Screen B (push)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Using Navigator.pushReplacement() - replaces current screen
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => ScreenB()),
                );
              },
              child: Text('Navigate to Screen B (pushReplacement)'),
            ),
          ],
        ),
      ),
    );
  }
}
