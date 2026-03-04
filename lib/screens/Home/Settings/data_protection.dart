import 'package:flutter/material.dart';
import 'privacy_policy.dart';

class DataProtectionScreen extends StatelessWidget {
  const DataProtectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Protection"),
        backgroundColor: Color(0xFFFFEB3B),
      ),
      body: ListTile(
        title: const Text(
          "Privacy Policy",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          // Navigate to Privacy Policy Page
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PrivacyPolicyScreen()), // Ensure correct class name
          );
        },
      ),
    );
  }
}
