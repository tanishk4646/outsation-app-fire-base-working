import 'package:flutter/material.dart';
import 'route_publishing_coordinator.dart';
import 'publish_set_price.dart';

void main() {
  runApp(MaterialApp(
    home: QuickBookingScreen(),
  ));
}

class QuickBookingScreen extends StatelessWidget {
  final _coordinator = RoutePublishingCoordinator();

  QuickBookingScreen({super.key});

  void _handleQuickBooking(BuildContext context, bool enabled) {
    _coordinator.updateQuickBooking(enabled: enabled);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PricePerSeatScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Button and Header
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        print("Back button pressed");
                        Navigator.pop(context); // To go back to the previous screen
                      },
                      child: Icon(Icons.arrow_back, size: 24),
                    ),
                    Icon(Icons.wifi, size: 20),
                  ],
                ),
              ),
              SizedBox(height: 20),
              // Clock Icon
              Center(
                child: Icon(
                  Icons.timer, // Replace with a custom image if needed
                  size: 120,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20),
              // Main Heading
              Center(
                child: Text(
                  'Enable Quick Booking\nfor your Passengers',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 30),
              // Features List
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      leading: Icon(Icons.notifications, color: Colors.blue),
                      title: Text(
                        'Greater Ease',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                          "No need to review every passenger’s request before it expires"),
                      onTap: () {
                        print("Greater Ease clicked");
                      },
                    ),
                    SizedBox(height: 10),
                    ListTile(
                      leading: Icon(Icons.group, color: Colors.blue),
                      title: Text(
                        'Get More Passengers',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                          "No need to review every passenger’s request before it expires"),
                      onTap: () {
                        print("Get More Passengers clicked");
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              // Quick Booking Section
              Divider(),
              GestureDetector(
                onTap: () {
                  _handleQuickBooking(context, true);
                },
                child: ListTile(
                  title: Text(
                    "Enable Quick Booking",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),
              GestureDetector(
                onTap: () {
                  _handleQuickBooking(context, false);
                },
                child: ListTile(
                  title: Text("Disable Quick Booking Review Every Request."),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
