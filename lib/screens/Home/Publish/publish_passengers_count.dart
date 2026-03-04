// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// void main() {
//   runApp(MaterialApp(
//     home: PassengerSelectionScreen(),
//     debugShowCheckedModeBanner: false,
//   ));
// }
//
// class PassengerSelectionScreen extends StatefulWidget {
//   @override
//   _PassengerSelectionScreenState createState() => _PassengerSelectionScreenState();
// }
//
// class _PassengerSelectionScreenState extends State<PassengerSelectionScreen> {
//   int passengerCount = 2;
//   bool comfortMode = true;
//
//   // Function to send passenger data to backend
//   Future<void> _sendPassengerData() async {
//     final url = Uri.parse('https://your-backend-api.com/rides');
//     final response = await http.post(
//       url,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({
//         'passengerCount': passengerCount,
//         'comfortMode': comfortMode,
//       }),
//     );
//
//     if (response.statusCode == 200) {
//       print('Data sent successfully: ${response.body}');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Passenger data sent successfully!')),
//       );
//       _navigateToNextScreen();
//     } else {
//       print('Failed to send data: ${response.statusCode}');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to send data. Please try again.')),
//       );
//     }
//   }
//
//   // Navigation to the next screen
//   void _navigateToNextScreen() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => NextScreen(passengerCount: passengerCount)),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Passenger Selection'),
//         backgroundColor: Colors.deepPurple,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//       ),
//       body: Column(
//         children: [
//           SizedBox(height: 30),
//           // Passenger Count Selection
//           Text(
//             'How many Passengers can you take?',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             textAlign: TextAlign.center,
//           ),
//           SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               IconButton(
//                 icon: Icon(Icons.remove_circle_outline, size: 40, color: Colors.deepPurple),
//                 onPressed: () {
//                   setState(() {
//                     if (passengerCount > 1) passengerCount--;
//                   });
//                 },
//               ),
//               Text(
//                 '$passengerCount',
//                 style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
//               ),
//               IconButton(
//                 icon: Icon(Icons.add_circle_outline, size: 40, color: Colors.deepPurple),
//                 onPressed: () {
//                   setState(() {
//                     if (passengerCount < 6) passengerCount++;
//                   });
//                 },
//               ),
//             ],
//           ),
//           SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: _sendPassengerData,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.deepPurple,
//               padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//             ),
//             child: Text(
//               'Confirm',
//               style: TextStyle(fontSize: 18, color: Colors.white),
//             ),
//           ),
//           SizedBox(height: 30),
//           Divider(thickness: 1),
//           SizedBox(height: 20),
//           // Passenger Comfort Section
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "Passenger's Comfort",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 10),
//                 Text(
//                   'Max. 2 in the back',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//                 ),
//                 Row(
//                   children: [
//                     Checkbox(
//                       value: comfortMode,
//                       activeColor: Colors.deepPurple,
//                       onChanged: (value) {
//                         setState(() {
//                           comfortMode = value!;
//                         });
//                       },
//                     ),
//                     Expanded(
//                       child: Text(
//                         'For comfort, keep the middle seat empty',
//                         style: TextStyle(fontSize: 16),
//                       ),
//                     ),
//                     Icon(Icons.people, color: Colors.grey),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Spacer(),
//           // Next Arrow Button
//           Align(
//             alignment: Alignment.bottomRight,
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: CircleAvatar(
//                 backgroundColor: Colors.deepPurple,
//                 radius: 30,
//                 child: IconButton(
//                   icon: Icon(Icons.arrow_forward, color: Colors.white),
//                   onPressed: _sendPassengerData,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // Next Screen Widget
// class NextScreen extends StatelessWidget {
//   final int passengerCount;
//   const NextScreen({Key? key, required this.passengerCount}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Next Screen'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Center(
//         child: Text(
//           'You selected $passengerCount passengers.',
//           style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//         ),
//       ),
//     );
//   }
// }


//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// void main() {
//   runApp(MaterialApp(
//     home: PassengerSelectionScreen(),
//     debugShowCheckedModeBanner: false,
//     routes: {
//       '/publish_passengers': (context) => PublishPassengerScreen(),
//     },
//   ));
// }
//
// class PassengerSelectionScreen extends StatefulWidget {
//   @override
//   _PassengerSelectionScreenState createState() => _PassengerSelectionScreenState();
// }
//
// class _PassengerSelectionScreenState extends State<PassengerSelectionScreen> {
//   int passengerCount = 2;
//   bool comfortMode = true;
//
//   // Function to send passenger data to backend
//   Future<void> _sendPassengerData() async {
//     final url = Uri.parse('https://your-backend-api.com/rides');
//     final response = await http.post(
//       url,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({
//         'passengerCount': passengerCount,
//         'comfortMode': comfortMode,
//       }),
//     );
//
//     if (response.statusCode == 200) {
//       print('Data sent successfully: ${response.body}');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Passenger data sent successfully!')),
//       );
//       Navigator.pushNamed(context, '/publish_passengers_count');
//     } else {
//       print('Failed to send data: ${response.statusCode}');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to send data. Please try again.')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Passenger Selection'),
//         backgroundColor: Colors.deepPurple,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//       ),
//       body: Column(
//         children: [
//           SizedBox(height: 30),
//           // Passenger Count Selection
//           Text(
//             'How many Passengers can you take?',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             textAlign: TextAlign.center,
//           ),
//           SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               IconButton(
//                 icon: Icon(Icons.remove_circle_outline, size: 40, color: Colors.deepPurple),
//                 onPressed: () {
//                   setState(() {
//                     if (passengerCount > 1) passengerCount--;
//                   });
//                 },
//               ),
//               Text(
//                 '$passengerCount',
//                 style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
//               ),
//               IconButton(
//                 icon: Icon(Icons.add_circle_outline, size: 40, color: Colors.deepPurple),
//                 onPressed: () {
//                   setState(() {
//                     if (passengerCount < 6) passengerCount++;
//                   });
//                 },
//               ),
//             ],
//           ),
//           SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: _sendPassengerData,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.deepPurple,
//               padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//             ),
//             child: Text(
//               'Confirm',
//               style: TextStyle(fontSize: 18, color: Colors.white),
//             ),
//           ),
//           SizedBox(height: 30),
//           Divider(thickness: 1),
//           SizedBox(height: 20),
//           // Passenger Comfort Section
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "Passenger's Comfort",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 10),
//                 Text(
//                   'Max. 2 in the back',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//                 ),
//                 Row(
//                   children: [
//                     Checkbox(
//                       value: comfortMode,
//                       activeColor: Colors.deepPurple,
//                       onChanged: (value) {
//                         setState(() {
//                           comfortMode = value!;
//                         });
//                       },
//                     ),
//                     Expanded(
//                       child: Text(
//                         'For comfort, keep the middle seat empty',
//                         style: TextStyle(fontSize: 16),
//                       ),
//                     ),
//                     Icon(Icons.people, color: Colors.grey),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Spacer(),
//           // Next Arrow Button
//           Align(
//             alignment: Alignment.bottomRight,
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: CircleAvatar(
//                 backgroundColor: Colors.deepPurple,
//                 radius: 30,
//                 child: IconButton(
//                   icon: Icon(Icons.arrow_forward, color: Colors.white),
//                   onPressed: _sendPassengerData,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class PublishPassengerScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Publish Passengers Count'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Center(
//         child: Text(
//           'Passengers Count Published Successfully!',
//           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           textAlign: TextAlign.center,
//         ),
//       ),
//     );
//   }
// }

//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// void main() {
//   runApp(MaterialApp(
//     home: PassengerSelectionScreen(),
//     debugShowCheckedModeBanner: false,
//     routes: {
//       '/publish_passengers_count': (context) => PublishPassengerScreen(),
//       '/next_screen': (context) => NextScreen(), // Added new route for next screen
//     },
//   ));
// }
//
// class PassengerSelectionScreen extends StatefulWidget {
//   @override
//   _PassengerSelectionScreenState createState() => _PassengerSelectionScreenState();
// }
//
// class _PassengerSelectionScreenState extends State<PassengerSelectionScreen> {
//   int passengerCount = 2;
//   bool comfortMode = true;
//   bool isConfirmed = false; // To track confirmation
//
//   // Function to send passenger data to backend
//   Future<void> _sendPassengerData() async {
//     final url = Uri.parse('https://your-backend-api.com/rides');
//     final response = await http.post(
//       url,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({
//         'passengerCount': passengerCount,
//         'comfortMode': comfortMode,
//       }),
//     );
//
//     if (response.statusCode == 200) {
//       print('Data sent successfully: ${response.body}');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Passenger data sent successfully!')),
//       );
//       setState(() {
//         isConfirmed = true;
//       });
//     } else {
//       print('Failed to send data: ${response.statusCode}');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to send data. Please try again.')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Passenger Selection'),
//         backgroundColor: Colors.deepPurple,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//       ),
//       body: Column(
//         children: [
//           SizedBox(height: 30),
//           // Passenger Count Selection
//           Text(
//             'How many Passengers can you take?',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             textAlign: TextAlign.center,
//           ),
//           SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               IconButton(
//                 icon: Icon(Icons.remove_circle_outline, size: 40, color: isConfirmed ? Colors.grey : Colors.deepPurple),
//                 onPressed: () {
//                   if (!isConfirmed) {
//                     setState(() {
//                       if (passengerCount > 1) passengerCount--;
//                     });
//                   }
//                 },
//               ),
//               Text(
//                 '$passengerCount',
//                 style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
//               ),
//               IconButton(
//                 icon: Icon(Icons.add_circle_outline, size: 40, color: isConfirmed ? Colors.grey : Colors.deepPurple),
//                 onPressed: () {
//                   if (!isConfirmed) {
//                     setState(() {
//                       if (passengerCount < 6) passengerCount++;
//                     });
//                   }
//                 },
//               ),
//             ],
//           ),
//           SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: isConfirmed ? null : _sendPassengerData,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: isConfirmed ? Colors.grey : Colors.deepPurple,
//               padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//             ),
//             child: Text(
//               isConfirmed ? 'Confirmed' : 'Confirm',
//               style: TextStyle(fontSize: 18, color: Colors.white),
//             ),
//           ),
//           SizedBox(height: 30),
//           Divider(thickness: 1),
//           SizedBox(height: 20),
//           // Passenger Comfort Section
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "Passenger's Comfort",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 10),
//                 Text(
//                   'Max. 2 in the back',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//                 ),
//                 Row(
//                   children: [
//                     Checkbox(
//                       value: comfortMode,
//                       activeColor: Colors.deepPurple,
//                       onChanged: (value) {
//                         if (!isConfirmed) {
//                           setState(() {
//                             comfortMode = value!;
//                           });
//                         }
//                       },
//                     ),
//                     Expanded(
//                       child: Text(
//                         'For comfort, keep the middle seat empty',
//                         style: TextStyle(fontSize: 16),
//                       ),
//                     ),
//                     Icon(Icons.people, color: Colors.grey),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Spacer(),
//           // Next Arrow Button
//           Align(
//             alignment: Alignment.bottomRight,
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: CircleAvatar(
//                 backgroundColor: Colors.deepPurple,
//                 radius: 30,
//                 child: IconButton(
//                   icon: Icon(Icons.arrow_forward, color: Colors.white),
//                   onPressed: () {
//                     Navigator.pushNamed(context, '/next_screen');
//                   },
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class PublishPassengerScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Publish Passengers Count'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Center(
//         child: Text(
//           'Passengers Count Published Successfully!',
//           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           textAlign: TextAlign.center,
//         ),
//       ),
//     );
//   }
// }
//
// class NextScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Next Screen'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Center(
//         child: Text(
//           'Welcome to the next screen!',
//           style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//         ),
//       ),
//     );
//   }
// }
//
// // working but no backend
// import 'package:flutter/material.dart';
// import 'route_publishing_coordinator.dart';
// import 'quick_booking.dart';
//
// //import 'package:outstation_app/screens/quick_booking.dart';
//
// void main() {
//   runApp(MaterialApp(
//     home: PassengerSelectionScreen(),
//     debugShowCheckedModeBanner: false,
//     routes: {
//       '/publish_passengers_count': (context) => PublishPassengerScreen(),
//       '/quick_booking': (context) => QuickBookingScreen(),
//     },
//   ));
// }
//
// class PassengerSelectionScreen extends StatefulWidget {
//   const PassengerSelectionScreen({super.key});
//
//   @override
//   _PassengerSelectionScreenState createState() => _PassengerSelectionScreenState();
// }
//
// class _PassengerSelectionScreenState extends State<PassengerSelectionScreen> {
//   int passengerCount = 2;
//   bool comfortMode = true;
//   bool isConfirmed = false; // To track confirmation
//   final _coordinator = RoutePublishingCoordinator();
//
//   void _updatePassengerData() {
//     _coordinator.updatePassengerCount(
//       passengerCount: passengerCount,
//       comfortMode: comfortMode,
//     );
//
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (_) => QuickBookingScreen())
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Passenger Selection'),
//         backgroundColor: Colors.deepPurple,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//       ),
//       body: Column(
//         children: [
//           SizedBox(height: 30),
//           // Passenger Count Selection
//           Text(
//             'How many Passengers can you take?',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             textAlign: TextAlign.center,
//           ),
//           SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               IconButton(
//                 icon: Icon(Icons.remove_circle_outline, size: 40, color: Colors.deepPurple),
//                 onPressed: () {
//                   setState(() {
//                     if (passengerCount > 1) {
//                       passengerCount--;
//                       isConfirmed = false; // Reset confirmation
//                     }
//                   });
//                 },
//               ),
//               Text(
//                 '$passengerCount',
//                 style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
//               ),
//               IconButton(
//                 icon: Icon(Icons.add_circle_outline, size: 40, color: Colors.deepPurple),
//                 onPressed: () {
//                   setState(() {
//                     if (passengerCount < 6) {
//                       passengerCount++;
//                       isConfirmed = false; // Reset confirmation
//                     }
//                   });
//                 },
//               ),
//             ],
//           ),
//           SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: isConfirmed ? null : _updatePassengerData, // Disable button if confirmed
//             style: ElevatedButton.styleFrom(
//               backgroundColor: isConfirmed ? Colors.grey : Colors.deepPurple,
//               padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//             ),
//             child: Text(
//               isConfirmed ? 'Confirmed' : 'Confirm',
//               style: TextStyle(fontSize: 18, color: Colors.white),
//             ),
//           ),
//           SizedBox(height: 30),
//           Divider(thickness: 1),
//           SizedBox(height: 20),
//           // Passenger Comfort Section
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "Passenger's Comfort",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 10),
//                 Text(
//                   'Max. 2 in the back',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//                 ),
//                 Row(
//                   children: [
//                     Checkbox(
//                       value: comfortMode,
//                       activeColor: Colors.deepPurple,
//                       onChanged: (value) {
//                         setState(() {
//                           comfortMode = value!; // Update checkbox independently
//                         });
//                       },
//                     ),
//                     Expanded(
//                       child: Text(
//                         'For comfort, keep the middle seat empty',
//                         style: TextStyle(fontSize: 16),
//                       ),
//                     ),
//                     Icon(Icons.people, color: Colors.grey),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Spacer(),
//           // Next Arrow Button
//           Align(
//             alignment: Alignment.bottomRight,
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: CircleAvatar(
//                 backgroundColor: Colors.deepPurple,
//                 radius: 30,
//                 child: IconButton(
//                   icon: Icon(Icons.arrow_forward, color: Colors.white),
//                   onPressed: () {
//                     Navigator.pushNamed(context, '/quick_booking');
//                   },
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class PublishPassengerScreen extends StatelessWidget {
//   const PublishPassengerScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Publish Passengers Count'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Center(
//         child: Text(
//           'Passengers Count Published Successfully!',
//           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           textAlign: TextAlign.center,
//         ),
//       ),
//     );
//   }
// }
//
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'route_publishing_coordinator.dart';
import 'quick_booking.dart';

void main() {
  runApp(MaterialApp(
    home: PassengerSelectionScreen(),
    debugShowCheckedModeBanner: false,
    routes: {
      '/publish_passengers_count': (context) => PublishPassengerScreen(),
      '/quick_booking': (context) => QuickBookingScreen(),
    },
  ));
}

class PassengerSelectionScreen extends StatefulWidget {
  const PassengerSelectionScreen({super.key});

  @override
  _PassengerSelectionScreenState createState() => _PassengerSelectionScreenState();
}

class _PassengerSelectionScreenState extends State<PassengerSelectionScreen> {
  int passengerCount = 2;
  bool comfortMode = true;
  bool isConfirmed = false;
  final _coordinator = RoutePublishingCoordinator();

  // Backend API URL (Replace with your actual FastAPI endpoint)
  final String apiUrl = "https://your-fastapi-backend.com/publish_passenger_count";

  // Function to send data to FastAPI backend
  Future<void> _sendPassengerData() async {
    final Map<String, dynamic> requestBody = {
      "vehicle_type": "car",
      "vehicle_id": "12345XYZ",
      "pickup_location": {
        "name": "Main Street",
        "latitude": 37.7749,
        "longitude": -122.4194,
        "description": "Near Central Mall"
      },
      "dropoff_location": {
        "name": "Downtown",
        "latitude": 37.3382,
        "longitude": -121.8863,
        "description": "Downtown Parking Lot"
      },
      "num_passengers": passengerCount,
      "journey_date": "2025-03-06",
      "journey_time": "10:00 AM",
      "price": {
        "amount": 10,
        "currency": "USD"
      },
      "quick_booking_enabled": false,
      "description": "Comfortable ride with AC",
      "is_completed": false,
      "helmet_provided": true,
      "requires_experience": false,
      "max_luggage_weight": 20,
      "publisher_id": "user_001",
      "published_at": DateTime.now().toIso8601String(),
    };

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        setState(() {
          isConfirmed = true;
        });

        // Navigate to Quick Booking screen
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => QuickBookingScreen()),
        );
      } else {
        print("Failed to send data. Status Code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error sending data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Passenger Selection'),
        backgroundColor: Colors.deepPurple,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 30),
          Text(
            'How many Passengers can you take?',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.remove_circle_outline, size: 40, color: Colors.deepPurple),
                onPressed: () {
                  setState(() {
                    if (passengerCount > 1) {
                      passengerCount--;
                      isConfirmed = false;
                    }
                  });
                },
              ),
              Text(
                '$passengerCount',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: Icon(Icons.add_circle_outline, size: 40, color: Colors.deepPurple),
                onPressed: () {
                  setState(() {
                    if (passengerCount < 6) {
                      passengerCount++;
                      isConfirmed = false;
                    }
                  });
                },
              ),
            ],
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: isConfirmed ? null : _sendPassengerData,
            style: ElevatedButton.styleFrom(
              backgroundColor: isConfirmed ? Colors.grey : Colors.deepPurple,
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            ),
            child: Text(
              isConfirmed ? 'Confirmed' : 'Confirm',
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
          SizedBox(height: 30),
          Divider(thickness: 1),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Passenger's Comfort",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  'Max. 2 in the back',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                Row(
                  children: [
                    Checkbox(
                      value: comfortMode,
                      activeColor: Colors.deepPurple,
                      onChanged: (value) {
                        setState(() {
                          comfortMode = value!;
                        });
                      },
                    ),
                    Expanded(
                      child: Text(
                        'For comfort, keep the middle seat empty',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Icon(Icons.people, color: Colors.grey),
                  ],
                ),
              ],
            ),
          ),
          Spacer(),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: CircleAvatar(
                backgroundColor: Colors.deepPurple,
                radius: 30,
                child: IconButton(
                  icon: Icon(Icons.arrow_forward, color: Colors.white),
                  onPressed: () {
                    Navigator.pushNamed(context, '/quick_booking');
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PublishPassengerScreen extends StatelessWidget {
  const PublishPassengerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Publish Passengers Count'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Text(
          'Passengers Count Published Successfully!',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
