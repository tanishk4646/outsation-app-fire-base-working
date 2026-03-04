// import 'package:flutter/material.dart';

// class RideDetailsScreen extends StatelessWidget {
//   final Map<String, dynamic> rideDetails;

//   RideDetailsScreen({required this.rideDetails});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Ride Details',
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Total Fare',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 Text(
//                   'Rs ${rideDetails['fare']}',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),
//             Column(
//               children: [
//                 _buildLocationRow(Icons.location_on, rideDetails['pickupLocation'], 'Baramati'),
//                 SizedBox(height: 8),
//                 _buildLocationRow(Icons.location_off, rideDetails['dropoffLocation'], 'Swargate'),
//               ],
//             ),
//             SizedBox(height: 16),
//             Divider(thickness: 1),
//             SizedBox(height: 16),
//             ListTile(
//               leading: CircleAvatar(
//                 backgroundColor: Colors.grey[300],
//                 child: Icon(Icons.person, color: Colors.white),
//               ),
//               title: Text(rideDetails['driverName']),
//               subtitle: Row(
//                 children: [
//                   Icon(Icons.star, color: Colors.yellow[700], size: 16),
//                   SizedBox(width: 4),
//                   Text('${rideDetails['rating']} - ${rideDetails['reviews']} reviews'),
//                 ],
//               ),
//               trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
//               onTap: () {
//                 // Navigate to driver profile or perform action
//               },
//             ),
//             Divider(thickness: 1),
//             SizedBox(height: 16),
//             ListTile(
//               leading: Icon(Icons.chat, color: Colors.blue),
//               title: Text('Chat with ${rideDetails['driverName']}'),
//               onTap: () {
//                 // Navigate to chat screen
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.call, color: Colors.green),
//               title: Text('Call ${rideDetails['driverName']}'),
//               onTap: () {
//                 // Call driver logic
//               },
//             ),
//             Spacer(),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                   decoration: BoxDecoration(
//                     color: Colors.green[100],
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Row(
//                     children: [
//                       Icon(Icons.check_circle, color: Colors.green[700], size: 16),
//                       SizedBox(width: 8),
//                       Text(
//                         'Status: Accepted',
//                         style: TextStyle(
//                           color: Colors.green[700],
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildLocationRow(IconData icon, String title, String subtitle) {
//     return Row(
//       children: [
//         Icon(icon, color: Colors.blue),
//         SizedBox(width: 8),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               title,
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 4),
//             Text(
//               subtitle,
//               style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }




// //Working details showing but no cancel button
// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:outstation_app/services/auth-service.dart';

// class RideDetailsScreen extends StatelessWidget {
//   final Map<String, dynamic> rideDetails;

//   RideDetailsScreen({required this.rideDetails});



//   Future<bool> cancelBookedRide(String bookingId) async {
//   try {
//     final AuthService _authService = AuthService();
//     final token = await _authService.getToken();
//     if (token == null) throw Exception('No authentication token found');

//     final response = await http.post(
//       Uri.parse('http://carpool.d3e6a7ehckd7eqcj.southeastasia.azurecontainer.io/rides/cancel'),
//       headers: {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       },
//       body: json.encode({
//         'booking_id': bookingId,
//       }),
//     );

//     if (response.statusCode == 200) {
//       return true;
//     } else {
//       print('Failed to cancel ride: ${response.statusCode}');
//       return false;
//     }
//   } catch (e) {
//     print('Error cancelling ride: $e');
//     return false;
//   }
// }

//   @override
//   Widget build(BuildContext context) {
//     // Extract ride details with safe null handling
//     final pickupLocation = rideDetails['pickup_location']?['name'] ?? 'Unknown';
//     final dropoffLocation = rideDetails['dropoff_location']?['name'] ?? 'Unknown';
//     final totalFare = rideDetails['price']?['amount']?.toString() ?? '0';
//     final currency = rideDetails['price']?['currency'] ?? 'INR';
//     final driverName = rideDetails['driver']?['name'] ?? 'N/A';
//     final driverRating = rideDetails['driver']?['rating']?.toString() ?? 'N/A';
//     final status = rideDetails['status'] ?? 'Unknown';

//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Ride Details'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Total Fare: ₹$totalFare $currency',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 10),
//             Row(
//               children: [
//                 Icon(Icons.location_on, color: Colors.green),
//                 SizedBox(width: 8),
//                 Text('Pickup: $pickupLocation'),
//               ],
//             ),
//             SizedBox(height: 10),
//             Row(
//               children: [
//                 Icon(Icons.location_off, color: Colors.red),
//                 SizedBox(width: 8),
//                 Text('Dropoff: $dropoffLocation'),
//               ],
//             ),
//             SizedBox(height: 20),
//             Text('Driver: $driverName', style: TextStyle(fontSize: 16)),
//             SizedBox(height: 10),
//             Text('Rating: $driverRating ★', style: TextStyle(fontSize: 16)),
//             SizedBox(height: 20),
//             Text('Status: $status', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../services/auth-service.dart';

class RideDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> rideDetails;
  final AuthService _authService = AuthService();

  RideDetailsScreen({super.key, required this.rideDetails}) {
  print('Ride details received: $rideDetails');
}


  void _cancelRide(BuildContext context, String bookingId) async {
  bool isCancelled = await _authService.cancelBookedRide(bookingId);
  if (isCancelled) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Ride cancelled successfully!')),
    );

    // Trigger refresh of the rides list
    Navigator.pop(context, true); // Pass true to indicate cancellation
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to cancel the ride')),
    );
  }
}



  @override
  Widget build(BuildContext context) {
    final pickupLocation = rideDetails['pickup_location']?['name'] ?? 'Unknown';
    final dropoffLocation = rideDetails['dropoff_location']?['name'] ?? 'Unknown';
    final totalFare = rideDetails['price']?['amount']?.toString() ?? '0';
    final currency = rideDetails['price']?['currency'] ?? 'INR';
    final status = rideDetails['status'] ?? 'Unknown';
    final bookingId = rideDetails['_id'] ?? '';


    return Scaffold(
      appBar: AppBar(
        title: Text('Ride Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Total Fare: ₹$totalFare $currency',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Pickup: $pickupLocation'),
            SizedBox(height: 10),
            Text('Dropoff: $dropoffLocation'),
            SizedBox(height: 10),
            Text('Status: $status'),
            SizedBox(height: 20),
            if (status != 'Cancelled')
              ElevatedButton(
  onPressed: () => _cancelRide(context, bookingId),
  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
  child: Text('Cancel Ride'),
),

          ],
        ),
      ),
    );
  }
}
