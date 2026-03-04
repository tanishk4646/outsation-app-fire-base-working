import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class NotificationDeleteScreen extends StatefulWidget {
  const NotificationDeleteScreen({super.key});

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationDeleteScreen> {
  // Function to handle the delete API call
  Future<void> deleteAllNotifications() async {
    final response = await http
        .delete(Uri.parse('http://localhost:3000/notifications/delete-all'));

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('All notifications deleted successfully')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to delete notifications')),
      );
    }
  }

  // Confirmation dialog
  void showDeleteConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.yellow[100],
          title: Text("Do you want to Delete all Notifications"),
          actions: [
            TextButton(
              child: Text(
                "Yes",
                style: TextStyle(color: Colors.green),
              ),
              onPressed: () {
                deleteAllNotifications(); // Call delete function
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
            TextButton(
              child: Text("No", style: TextStyle(color: Colors.red)),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notifications"),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              // Navigate to notification settings
            },
          ),
        ],
      ),
      body: Center(
        child: IconButton(
          icon: Icon(Icons.delete, size: 40),
          onPressed: showDeleteConfirmationDialog,
        ),
      ),
    );
  }
}
