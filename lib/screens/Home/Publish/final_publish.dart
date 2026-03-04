import 'package:flutter/material.dart';
import 'route_publishing_coordinator.dart';
import 'ride_published_screen.dart';

class AddRideDetailsScreen extends StatefulWidget {
  const AddRideDetailsScreen({super.key});

  @override
  _AddRideDetailsScreenState createState() => _AddRideDetailsScreenState();
}

class _AddRideDetailsScreenState extends State<AddRideDetailsScreen> {
  final _coordinator = RoutePublishingCoordinator();
  final TextEditingController _controller = TextEditingController();

  Future<void> publishNewRoute() async {
    try {
      final success = await _coordinator.publishRoute(
        description: _controller.text,
        context: context,
      );
  
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Route published successfully!")),
        );
  
        if (_coordinator.hasReturnJourney()) {
          final returnSuccess = await _coordinator.publishReturnRoute(
            description: _controller.text,
            context: context,
          );
  
          if (returnSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Return Route published successfully!")),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Failed to publish Return route")),
            );
          }
        }
  
        // Navigate to the RidePublishedScreen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => RidePublishedScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to publish route")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${e.toString()}")),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Text(
              'Anything to add about your ride?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: TextField(
                controller: _controller,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Flexible about where and when to meet?',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(12.0),
                ),
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ),
            Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: publishNewRoute,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade600,
                  minimumSize: Size(150, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text(
                  'Publish',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// import '../home_page.dart';
// import '../../../services/auth-service.dart';

// //import 'home_page.dart';

// void main() {
//   runApp(MaterialApp(
//     home: AddRideDetailsScreen(),
//     debugShowCheckedModeBanner: false,
//     routes: {
//       '/home': (context) => HomePage(), // Example route definition
//     },
//   ));
// }

// class AddRideDetailsScreen extends StatefulWidget {
//   @override
//   _AddRideDetailsScreenState createState() => _AddRideDetailsScreenState();
// }

// class _AddRideDetailsScreenState extends State<AddRideDetailsScreen> {
//   final AuthService _authService = AuthService();
//   TextEditingController _controller = TextEditingController();

//   Future<void> publishNewRoute() async {
//     // Get all the data from previous screens using Navigator arguments
//     final Map<String, dynamic> routeData = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    
//     try {
//       final result = await _authService.publishRoute(
//         name: "Route from ${routeData['pickup_name']} to ${routeData['dropoff_name']}",
//         pickupLocation: routeData['pickup_location'],
//         pickupDescription: routeData['pickup_name'],
//         dropoffLocation: routeData['dropoff_location'],
//         dropoffDescription: routeData['dropoff_name'],
//         intermediateStops: routeData['intermediate_stops'] ?? [],
//         numPassengers: routeData['passenger_count'] ?? 4,
//         carId: routeData['car_id'] ?? "default-car-id",
//         journeyDate: routeData['journey_date'],
//         journeyTime: routeData['journey_time'],
//         amount: routeData['price'].toDouble(),
//         currency: "INR",
//         quickBookingEnabled: false,
//         description: _controller.text,
//       );

//       if (result != null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Route published successfully!")),
//         );
//         Navigator.pushNamedAndRemoveUntil(
//           context,
//           '/home',
//           (route) => false,
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Failed to publish route")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: ${e.toString()}")),
//       );
//     }
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             Navigator.pop(context); // Navigate back
//           },
//         ),
//         backgroundColor: Colors.white,
//         elevation: 0,
//       ),
//       backgroundColor: Colors.white,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 10),
//             // Heading
//             Text(
//               'Anything to add about your ride?',
//               style: TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             SizedBox(height: 20),
//             // Input Box
//             Container(
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade200,
//                 borderRadius: BorderRadius.circular(8.0),
//               ),
//               child: TextField(
//                 controller: _controller,
//                 maxLines: 3,
//                 decoration: InputDecoration(
//                   hintText: 'Flexible about where and when to meet?',
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(
//                     vertical: 12.0,
//                     horizontal: 12.0,
//                   ),
//                 ),
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.black87,
//                 ),
//               ),
//             ),
//             Spacer(),
//             // Publish Button
//             Center(
//               child: GestureDetector(
//                 onTap: publishNewRoute,
//                 child: Container(
//                   width: 150,
//                   padding: EdgeInsets.symmetric(vertical: 12),
//                   decoration: BoxDecoration(
//                     color: Colors.amber.shade600,
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                   child: Text(
//                     'Publish',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: 40),
//           ],
//         ),
//       ),
//     );
//   }
// }


/*
import 'package:flutter/material.dart';

import '../home_page.dart';
import '../../../services/auth-service.dart';
import 'ride_published_screen.dart';
//import '../ride_published_screen.dart'; // Import the RidePublishedScreen

void main() {
  runApp(MaterialApp(
    home: AddRideDetailsScreen(),
    debugShowCheckedModeBanner: false,
    routes: {
      '/home': (context) => HomePage(), // Example route definition
    },
  ));
}

class AddRideDetailsScreen extends StatefulWidget {
  @override
  _AddRideDetailsScreenState createState() => _AddRideDetailsScreenState();
}

class _AddRideDetailsScreenState extends State<AddRideDetailsScreen> {
  final AuthService _authService = AuthService();
  TextEditingController _controller = TextEditingController();

  Future<void> publishNewRoute() async {
    // Get all the data from previous screens using Navigator arguments
    final Map<String, dynamic> routeData =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    try {
      final result = await _authService.publishRoute(
        name: "Route from ${routeData['pickup_name']} to ${routeData['dropoff_name']}",
        pickupLocation: routeData['pickup_location'],
        pickupDescription: routeData['pickup_name'],
        dropoffLocation: routeData['dropoff_location'],
        dropoffDescription: routeData['dropoff_name'],
        intermediateStops: routeData['intermediate_stops'] ?? [],
        numPassengers: routeData['passenger_count'] ?? 4,
        carId: routeData['car_id'] ?? "default-car-id",
        journeyDate: routeData['journey_date'],
        journeyTime: routeData['journey_time'],
        amount: routeData['price'].toDouble(),
        currency: "INR",
        quickBookingEnabled: false,
        description: _controller.text,
      );

      if (result != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Route published successfully!")),
        );
        // Navigate to RidePublishedScreen
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RidePublishedScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to publish route")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${e.toString()}")),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            // Heading
            Text(
              'Anything to add about your ride?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 20),
            // Input Box
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: TextField(
                controller: _controller,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Flexible about where and when to meet?',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 12.0,
                    horizontal: 12.0,
                  ),
                ),
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ),
            Spacer(),
            // Publish Button
            Center(
              child: GestureDetector(
                onTap: publishNewRoute,
                child: Container(
                  width: 150,
                  padding: EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade600,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Text(
                    'Publish',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

*/