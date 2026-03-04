import 'package:flutter/material.dart';
import '../Your Rides/your_rides_screen.dart';
import 'route_publishing_coordinator.dart';
import 'final_publish.dart';

void main() {
  runApp(MaterialApp(
    home: ReturnPricePerSeatScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class ReturnPricePerSeatScreen extends StatefulWidget {
  const ReturnPricePerSeatScreen({super.key});

  @override
  _ReturnPricePerSeatScreenState createState() =>
      _ReturnPricePerSeatScreenState();
}

class _ReturnPricePerSeatScreenState extends State<ReturnPricePerSeatScreen> {
  int _price = 320; // Initial price
  final int _minPrice = 100;
  final int _maxPrice = 1000;
  final _coordinator = RoutePublishingCoordinator();

  // Function to decrease price
  void _decreasePrice() {
    setState(() {
      if (_price > _minPrice) _price -= 10;
    });
  }

  // Function to increase price
  void _increasePrice() {
    setState(() {
      if (_price < _maxPrice) _price += 10;
    });
  }

  void _handlePriceSet() async {
  // Update the return route price in the coordinator
  _coordinator.updateReturnPrice(amount: _price.toDouble());

  // Navigate to the final publish screen
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => AddRideDetailsScreen()),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); // Navigate back
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Text(
              'Set your price per seat',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Decrease button
                GestureDetector(
                  onTap: _decreasePrice,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue.withOpacity(0.2),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Icon(Icons.remove, color: Colors.blue, size: 32),
                  ),
                ),
                SizedBox(width: 30),
                // Price display
                Text(
                  '₹$_price',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(width: 30),
                // Increase button
                GestureDetector(
                  onTap: _increasePrice,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue.withOpacity(0.2),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Icon(Icons.add, color: Colors.blue, size: 32),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            // Recommended price range
            Container(
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(
                'Recommended price: ₹310 - ₹330',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
            SizedBox(height: 40),
            // Description
            Text(
              'Perfect price for the ride!\nYou’ll get passengers in no time.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            Spacer(),
            // Save or Next action
            Align(
              alignment: Alignment.bottomRight,
              child: GestureDetector(
                onTap: _handlePriceSet, // Navigate on tapping the check icon
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black54,
                  ),
                  padding: EdgeInsets.all(16),
                  child: Icon(Icons.check, color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class RidePublishedScreen extends StatelessWidget {
  final bool isProfileUpdated = false;

  const RidePublishedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Your ride is published!'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        // Use Center widget for overall centering
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center, // Center content vertically
            crossAxisAlignment:
                CrossAxisAlignment.center, // Align content horizontally
            children: [
              // Profile Icon
              Icon(
                Icons.directions_car, // Use car icon
                size: 80,
                color: Colors.grey[700],
              ),
              SizedBox(height: 20),

              // Success Message
              Text(
                'Return Ride Published Successfully!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),

              // Description message
              Text(
                'Your ride is now available for passengers.\nYou’ll receive bookings soon!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              SizedBox(height: 40),

              // Button to navigate to 'Your Rides' screen
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => YourRidesScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue, // Button color

                  padding:
                      EdgeInsets.symmetric(vertical: 16.0, horizontal: 40.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text(
                  'See My Ride Offer',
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
