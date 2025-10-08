import 'package:flutter/material.dart';

class AboutView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.info,
              size: 80,
              color: Colors.blueGrey,
            ),
            SizedBox(height: 20),
            Text(
              'About SnapBook',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'SnapBook is a professional photography booking platform that connects clients with skilled photographers.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              'Features:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text('• Solo Portrait Photography'),
            Text('• Group Portrait Photography'),
            Text('• Event Coverage'),
            Text('• Easy Booking System'),
            Text('• Professional Service'),
          ],
        ),
      ),
    );
  }
}
