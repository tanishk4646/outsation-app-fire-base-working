import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            Expanded(
              child: Text(
                'Notifications',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Icon(Icons.notifications),
          ],
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          SizedBox(height: 50),
          Center(
            child: Text(
              'No any Notification',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 8),
          Center(
            child: Text(
              'We will notify you\nwhenever any new activity happens',
              textAlign: TextAlign.center, // Fixed placement
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ),
          SizedBox(height: 30),
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/home');

                // Add the functionality to start the journey
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Journey started!'),
                  ),
                );
              },
              child: Text(
                'Start Your Journey',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/notificationdelete');
                  // Functionality for Delete (to be added later)
                },
                icon: Icon(Icons.delete, size: 30),
              ),
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/notificationsettings');
                  // Functionality for Settings (to be added later)
                },
                icon: Icon(Icons.settings, size: 30),
              ),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
