import 'package:flutter/material.dart';

import '../Your Rides/your_rides_screen.dart';
import 'route_publishing_coordinator.dart';
//import 'your_rides_screen.dart';

class RidePublishedScreen extends StatelessWidget {
  final RoutePublishingCoordinator _coordinator = RoutePublishingCoordinator();

  RidePublishedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Check if it's a return journey
    bool hasReturnJourney = _coordinator.currentRouteData['has_return_journey'] ?? false;

    return Scaffold(
      appBar: AppBar(
        title: Text(hasReturnJourney 
          ? 'Return Ride Published Successfully!' 
          : 'Ride Published Successfully!'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.directions_car,
                size: 80,
                color: Colors.grey[700],
              ),
              SizedBox(height: 20),
              Text(
                hasReturnJourney 
                  ? 'Your return ride is now available for passengers.' 
                  : 'Your ride is now available for passengers.',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Text(
                hasReturnJourney 
                  ? "You've published both your outbound and return rides.\nYou'll receive bookings soon!"
                  : "You'll receive bookings soon!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => YourRidesScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 40.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text(
                  'See My Ride Offers',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*
class RidePublishedScreen extends StatelessWidget {
  final bool isProfileUpdated = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Your ride is published!'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 20),
            Icon(Icons.account_circle, size: 100, color: Colors.grey),
            SizedBox(height: 20),
            Text(
              'One last step: we need you to verify your profile',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.add),
              title: Text('Verify your Govt. ID'),
              onTap: () {
                // Navigate to ID verification page
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.add),
              title: Text('Confirm your email'),
              onTap: () {
                // Navigate to email confirmation page
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.check, color: Colors.green),
              title: Text('Confirmed phone number'),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => YourRidesScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
              ),
              child: Text('See my ride offer'),
            ),
          ],
        ),
      ),
    );
  }
}
*/