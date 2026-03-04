import 'package:flutter/material.dart';
import 'how_it_works.dart'; // Import the new screen
import 'help_centre.dart';
import 'contact_us.dart';

void main() {
  runApp(const MaterialApp(
    home: HelpScreen(),
  ));
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Help",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.teal),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        children: [
          _buildListTile(context, "How it works",
              const HowItWorks()), // Navigate to the How It Works screen
          _buildListTile(context, "Help Centre", const HelpCentre()),
          _buildListTile(context, "Insurance", null),
          _buildListTile(context, "Contact Us", const ContactScreen()),
        ],
      ),
    );
  }

  Widget _buildListTile(BuildContext context, String title, Widget? screen) {
    return Column(
      children: [
        ListTile(
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 18),
          onTap: () {
            if (screen != null) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => screen),
              );
            }
          },
        ),
        const Divider(height: 1, thickness: 0.5),
      ],
    );
  }
}
