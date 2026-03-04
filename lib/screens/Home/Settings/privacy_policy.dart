import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget { // Changed class name for consistency
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        backgroundColor: Colors.yellow, // Consistency in app theme
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SectionTitle(title: "1. Introduction"),
            SectionText(content: "Welcome to Outstation App. Your privacy and data security are our top priorities..."),
            
            SectionTitle(title: "2. Definitions"),
            SectionText(content: '"We," "Us," or "Outstation App" refers to [Company Name]...'),
            
            SectionTitle(title: "3. Data Collection and Processing"),
            SectionText(content: "We collect the following types of data when you use Outstation App:"),

            SubSectionTitle(title: "3.1 Personal Data You Provide"),
            SectionText(content: "✅ Account Information: Name, email, phone number, date of birth, profile photo."),
            SectionText(content: "✅ Identity Verification: Government-issued ID..."),

            SubSectionTitle(title: "3.2 Automatically Collected Data"),
            SectionText(content: "✅ Location Data: Real-time GPS tracking..."),

            SubSectionTitle(title: "3.3 Data from Third Parties"),
            SectionText(content: "✅ Social Login Providers: Google, Facebook, Apple..."),

            SectionTitle(title: "4. Purpose of Data Usage"),
            SectionText(content: "4.1 Service Operations"),
            SectionText(content: "🔹 Processing ride requests..."),

            SectionTitle(title: "5. Data Sharing & Third Parties"),
            SectionText(content: "We do not sell your data. However, we share data with:"),
            SectionText(content: "✅ Payment Processors (Stripe, Razorpay, PayPal)..."),

            SectionTitle(title: "6. Data Storage & Security"),
            SectionText(content: "🔐 Encryption: Data is encrypted at rest and in transit..."),

            SectionTitle(title: "7. Your Rights & Controls"),
            SectionText(content: "✅ View, edit, or update your personal information..."),

            SectionTitle(title: "8. International Data Transfers"),
            SectionText(content: "We comply with GDPR (EU), CCPA (California), and IT Act 2000 (India)..."),

            SectionTitle(title: "9. Cookies & Tracking Technologies"),
            SectionText(content: "🍪 Remember your preferences and login details..."),

            SectionTitle(title: "10. Changes to this Privacy Policy"),
            SectionText(content: "We may update this policy periodically..."),

            SectionTitle(title: "11. Contact Us"),
            SectionText(content: "📧 Email: support@outstationapp.com"),

            SectionTitle(title: "12. Future Updates & Enhancements"),
            SectionText(content: "🔜 Chat Feature Privacy Controls (End-to-End Encryption)..."),
          ],
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class SubSectionTitle extends StatelessWidget {
  final String title;
  const SubSectionTitle({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0, bottom: 4.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class SectionText extends StatelessWidget {
  final String content;
  const SectionText({required this.content, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(content),
    );
  }
}
