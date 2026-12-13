import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About App')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(Icons.palette, size: 80, color: Colors.deepPurple),
            ),
            SizedBox(height: 16),
            Text(
              'Meme & Social Post Designer',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Version 1.0.0',
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 16),
            Divider(),
            SizedBox(height: 16),
            Text(
              'Course & University Information',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'CSC303 - Mobile Application Development\nCOMSATS University Islamabad',
              style: TextStyle(height: 1.4),
            ),
            SizedBox(height: 20),
            Text(
              'Development Team',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• Person 1: Navigation & Shell Layout'),
                    SizedBox(height: 6),
                    Text('• Person 2: Editor, Gallery & Categories'),
                    SizedBox(height: 6),
                    Text('• Person 3: Designs, Analytics & Database'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Features',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              '• Create and edit custom memes and social posts.\n'
              '• Select custom background images from gallery.\n'
              '• Custom text styles, fonts, and colors.\n'
              '• Firebase Authentication support.\n'
              '• Dark and Light theme modes.',
              style: TextStyle(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
