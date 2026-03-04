import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Settings',
            style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); // Navigate back to HomePage
          },
        ),
      ),
      body: ListView(
        children: [
          ListTile(
            title: Text('Ratings'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/ratings');
            },
          ),
          const Divider(),
          ListTile(
            title: Text('Communication preferences'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/communication_preferences');
            },
          ),
          ListTile(
            title: Text('Password'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/password');
            },
          ),
          ListTile(
            title: Text('Postal Address'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/postal_address');
            },
          ),
          const Divider(),
          ListTile(
            title: Text('Payout methods'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/payout_methods');
            },
          ),
          ListTile(
            title: Text('Payouts'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/payouts');
            },
          ),
          ListTile(
            title: Text('Payment methods'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/payment_methods');
            },
          ),
          ListTile(
            title: Text('Payments & refunds'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/payment_refunds');
            },
          ),
          const Divider(),
          ListTile(
            title: Text('Help'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/help');
            },
          ),
          ListTile(
            title: Text('Terms and Conditions'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/terms_conditions');
            },
          ),
          ListTile(
            title: Text('Data protection'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/data_protection');
            },
          ),
          ListTile(
            title: Text('My Contribution'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Navigate to Settings Page
              Navigator.pushNamed(context, '/my_contribution');
            },
          ),
          const Divider(),
          ListTile(
            title: const Text('Log out', style: TextStyle(color: Colors.red)),
            onTap: () {
              // Navigate to logout page or implement logout functionality
              Navigator.pushNamed(context, '/');
            },
          ),
          ListTile(
            title: const Text('Close my account',
                style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
