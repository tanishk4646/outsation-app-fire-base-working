import 'package:flutter/material.dart';
import 'route_publishing_coordinator.dart';
import 'final_publish.dart';
import 'return_route_screen.dart';
import 'ride_published_screen.dart';

class ReturnRideScreen extends StatelessWidget {
  final _coordinator = RoutePublishingCoordinator();

  ReturnRideScreen({super.key});

  void _handleReturnChoice(BuildContext context, bool hasReturn) async {
    _coordinator.updateReturnJourney(hasReturnJourney: hasReturn);

    if (hasReturn) {
      // Navigate to return route selection if user wants return journey
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ReturnRouteScreen()),
      );
    } else {
      // Publish the main route and skip to final publishing
      bool mainRoutePublished = await _coordinator.publishRoute(
        description: "One-way trip",
        context: context,
      );

      if (mainRoutePublished) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => RidePublishedScreen()),
        );
      } else {
        // Handle publishing error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to publish route")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(
              'Planning to return?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 40),
            // Return journey option
            _buildOptionCard(
              context: context,
              title: 'Yes, I\'ll make a return journey',
              subtitle: 'Create another ride offer for your return',
              icon: Icons.loop,
              onTap: () => _handleReturnChoice(context, true),
            ),
            SizedBox(height: 16),
            // No return journey option
            _buildOptionCard(
              context: context,
              title: 'No, one-way trip only',
              subtitle: 'Proceed with single journey',
              icon: Icons.arrow_forward,
              onTap: () => _handleReturnChoice(context, false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.blue),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

/*
import 'package:flutter/material.dart';
import 'route_publishing_coordinator.dart';
import 'final_publish.dart';

void main() {
  runApp(MaterialApp(
    home: ReturnRideScreen(),
  ));
}

class ReturnRideScreen extends StatelessWidget {
  final _coordinator = RoutePublishingCoordinator();

  void _handleReturnChoice(BuildContext context, bool hasReturn) {
    _coordinator.updateReturnJourney(hasReturnJourney: hasReturn);
    
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddRideDetailsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back Button
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: GestureDetector(
                onTap: () {
                  print("Back button pressed");
                  Navigator.pop(context); // Go back to the previous screen
                },
                child: Icon(
                  Icons.arrow_back, // Back arrow icon
                  size: 28,
                ),
              ),
            ),
            SizedBox(height: 30),
            // Large Icon (Return Arrow)
            Center(
              child: Icon(
                Icons.subdirectory_arrow_left, // Return ride arrow icon
                size: 120,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 20),
            // Main Heading Text
            Center(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "Coming back?\n",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    TextSpan(
                      text: "Publish return ride also!",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 40),
            // Options
            Column(
              children: [
                // "Yes, sure!" Option
                GestureDetector(
                  onTap: () {
                    print("Yes, sure! pressed");
                    _handleReturnChoice(context, true);
                    // Navigator.pushNamed(context, '/final_publish');
                    // Add logic to publish return ride
                  },
                  child: ListTile(
                    title: Text(
                      "Yes, sure!",
                      style: TextStyle(fontSize: 18),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios),
                  ),
                ),
                Divider(),
                // "No, thanks" Option
                GestureDetector(
                  onTap: () {
                    print("No, thanks pressed");
                    _handleReturnChoice(context, false);
                    // Navigator.pushNamed(context, '/final_publish');
                    // Add logic for decline action
                  },
                  child: ListTile(
                    title: Text(
                      "No, thanks",
                      style: TextStyle(fontSize: 18),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

*/