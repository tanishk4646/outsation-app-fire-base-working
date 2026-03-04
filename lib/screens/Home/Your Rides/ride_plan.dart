import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../services/auth-service.dart';
import 'package:intl/intl.dart';

class RidePlanScreen extends StatefulWidget {
  final String rideId;

  const RidePlanScreen({super.key, required this.rideId});

  @override
  _RidePlanScreenState createState() => _RidePlanScreenState();
}

class _RidePlanScreenState extends State<RidePlanScreen> {
  final AuthService _authService = AuthService();
  bool isLoading = true;
  bool hasError = false;
  Map<String, dynamic>? rideDetails;

  @override
  void initState() {
    super.initState();
    fetchRideDetails();
  }

  Future<void> fetchRideDetails() async {
    try {
      final token = await _authService.getToken();
      if (token == null) throw Exception('No authentication token found');

      final response = await http.get(
        Uri.parse(
            'https://carpoolfastapi-build-tag-13.onrender.com/rides/${widget.rideId}'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          rideDetails = json.decode(response.body);
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load ride details');
      }
    } catch (e) {
      setState(() {
        hasError = true;
        isLoading = false;
      });
    }
  }

  Widget _buildRideDetailsCard() {
    if (rideDetails == null) return SizedBox();

    final pickupLocation = rideDetails!['pickup_location'];
    final dropoffLocation = rideDetails!['dropoff_location'];
    final price = rideDetails!['price'];
    final journeyDate = DateTime.parse(rideDetails!['journey_date']);
    final journeyTime = rideDetails!['journey_time'];
    final intermediateStops = List<Map<String, dynamic>>.from(
        rideDetails!['intermediate_stops'] ?? []);

    return Card(
      elevation: 2,
      margin: EdgeInsets.all(16),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ride Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 16),
            _buildLocationSection(
              icon: Icons.location_on,
              title: 'Pickup Location',
              location: pickupLocation['name'],
              address: pickupLocation['address'],
              color: Colors.green,
            ),
            if (intermediateStops.isNotEmpty) ...[
              SizedBox(height: 16),
              Text(
                'Stops',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
              ...intermediateStops.map((stop) => _buildIntermediateStop(stop)),
            ],
            SizedBox(height: 16),
            _buildLocationSection(
              icon: Icons.location_off,
              title: 'Drop-off Location',
              location: dropoffLocation['name'],
              address: dropoffLocation['address'],
              color: Colors.red,
            ),
            Divider(height: 32),
            _buildInfoRow(
              'Date',
              DateFormat('EEEE, MMMM d, y').format(journeyDate),
              Icons.calendar_today,
            ),
            SizedBox(height: 8),
            _buildInfoRow(
              'Time',
              journeyTime.substring(0, 5),
              Icons.access_time,
            ),
            SizedBox(height: 8),
            _buildInfoRow(
              'Price',
              '${price['amount']} ${price['currency']}',
              Icons.attach_money,
            ),
            if (rideDetails!['description'] != null) ...[
              Divider(height: 32),
              Text(
                'Additional Information',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 8),
              Text(
                rideDetails!['description'],
                style: TextStyle(fontSize: 14),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLocationSection({
    required IconData icon,
    required String title,
    required String location,
    required String address,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        SizedBox(height: 4),
        Row(
          children: [
            Icon(icon, color: color, size: 20),
            SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    location,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    address,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildIntermediateStop(Map<String, dynamic> stop) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(Icons.radio_button_unchecked, color: Colors.blue, size: 20),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stop['name'],
                  style: TextStyle(fontSize: 16),
                ),
                if (stop['address'] != null)
                  Text(
                    stop['address'],
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                if (stop['estimated_arrival_time'] != null)
                  Text(
                    'ETA: ${stop['estimated_arrival_time']}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blue,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        SizedBox(width: 8),
        Text(
          '$label:',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        SizedBox(width: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Ride Details',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : hasError
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Failed to load ride details',
                        style: TextStyle(color: Colors.red),
                      ),
                      ElevatedButton(
                        onPressed: fetchRideDetails,
                        child: Text('Try Again'),
                      ),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildRideDetailsCard(),
                      if (rideDetails?['booked_passengers']?.isNotEmpty) ...[
                        Padding(
                          padding: EdgeInsets.all(16),
                          child: Text(
                            'Booked Passengers',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        ...List<Map<String, dynamic>>.from(
                                rideDetails!['booked_passengers'])
                            .map((passenger) => _buildPassengerCard(passenger)),
                      ],
                    ],
                  ),
                ),
    );
  }

  Widget _buildPassengerCard(Map<String, dynamic> passenger) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(Icons.person),
        ),
        title: Text(passenger['name']),
        subtitle: Text('${passenger['num_passengers']} passenger(s)'),
        trailing: Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _getStatusColor(passenger['booking_status'])[0],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            passenger['booking_status'].toUpperCase(),
            style: TextStyle(
              color: _getStatusColor(passenger['booking_status'])[1],
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  List<Color> _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return [Colors.orange[100]!, Colors.orange[700]!];
      case 'verified':
        return [Colors.green[100]!, Colors.green[700]!];
      case 'completed':
        return [Colors.blue[100]!, Colors.blue[700]!];
      case 'cancelled':
        return [Colors.red[100]!, Colors.red[700]!];
      default:
        return [Colors.grey[100]!, Colors.grey[700]!];
    }
  }
}

// import 'package:flutter/material.dart';

// class RidePlanScreen extends StatefulWidget {
//   final String rideId;

//   RidePlanScreen({required this.rideId});

//   @override
//   _RidePlanScreenState createState() => _RidePlanScreenState();
// }

// class _RidePlanScreenState extends State<RidePlanScreen> {
//   bool isProfileComplete = false; // Placeholder: Replace with actual profile completion check
//   Map<String, dynamic> rideDetails = {
//     'startLocation': 'Enter Starting Location',
//     'endLocation': 'Enter Drop Location',
//     'date': DateTime.now().toString(),
//     'rideId': ''
//   };

//   List<Map<String, String>> coTravellers = [
//     {'name': 'John Doe', 'id': 'user1', 'price': '100', 'seats': '1'}
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Ride Plan'),
//       ),
//       body: isProfileComplete
//           ? Column(
//               children: [
//                 _rideDetailsForm(),
//                 SizedBox(height: 20),
//                 Text(
//                   'Co-Travellers',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: coTravellers.length,
//                     itemBuilder: (context, index) {
//                       return ListTile(
//                         title: Text(coTravellers[index]['name']!),
//                         subtitle: Text(
//                             'Seats: ${coTravellers[index]['seats']} | Price: ${coTravellers[index]['price']}'),
//                         onTap: () {
//                           _showCoTravellerDetails(context, coTravellers[index]);
//                         },
//                       );
//                     },
//                   ),
//                 ),
//                 TextButton(
//                   onPressed: () {
//                     _showPublicationStats();
//                   },
//                   child: Text('See Your Publication Online'),
//                 ),
//               ],
//             )
//           : Center(
//               child: ElevatedButton(
//                 onPressed: () {
//                   // Navigate to profile completion screen
//                 },
//                 child: Text('Complete Your Profile'),
//               ),
//             ),
//     );
//   }

//   Widget _rideDetailsForm() {
//     return Card(
//       margin: EdgeInsets.all(10),
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             Text(
//               'Ride Details',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             TextFormField(
//               initialValue: rideDetails['startLocation'],
//               decoration: InputDecoration(labelText: 'Start Location'),
//               onChanged: (value) {
//                 setState(() {
//                   rideDetails['startLocation'] = value;
//                 });
//               },
//             ),
//             TextFormField(
//               initialValue: rideDetails['endLocation'],
//               decoration: InputDecoration(labelText: 'End Location'),
//               onChanged: (value) {
//                 setState(() {
//                   rideDetails['endLocation'] = value;
//                 });
//               },
//             ),
//             TextFormField(
//               initialValue: rideDetails['date'],
//               decoration: InputDecoration(labelText: 'Date'),
//               onChanged: (value) {
//                 setState(() {
//                   rideDetails['date'] = value;
//                 });
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showCoTravellerDetails(
//       BuildContext context, Map<String, String> coTraveller) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text(coTraveller['name']!),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text('Price: ${coTraveller['price']}'),
//             Text('Seats: ${coTraveller['seats']}'),
//             SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: () {
//                 // Navigate to chat window
//                 Navigator.pop(context);
//               },
//               child: Text('Message'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 // Call functionality
//               },
//               child: Text('Call'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//                 _cancelRide(context, coTraveller['name']!);
//               },
//               child: Text('Cancel'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _cancelRide(BuildContext context, String coTravellerName) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text('Cancel Ride for $coTravellerName'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Reason for Cancellation'),
//             ),
//             SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//                 // Perform cancellation logic
//               },
//               child: Text('Confirm Cancellation'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showPublicationStats() {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text('Publication Stats'),
//         content: Text('Number of views and other stats here.'),
//         actions: [
//           ElevatedButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             child: Text('Close'),
//           ),
//         ],
//       ),
//     );
//   }
// }

/*
import 'package:flutter/material.dart';

class RidePlanScreen extends StatefulWidget {
  final String rideId;

  RidePlanScreen({required this.rideId});

  @override
  _RidePlanScreenState createState() => _RidePlanScreenState();
}

class _RidePlanScreenState extends State<RidePlanScreen> {
  bool isProfileComplete =
      false; // Placeholder: Replace with actual profile completion check
  Map<String, dynamic> rideDetails = {
    'startLocation': 'Enter Starting Location',
    'endLocation': 'Enter Drop Location',
    'date': DateTime.now().toString(),
    'rideId': ''
  };

  List<Map<String, String>> coTravellers = [
    {'name': 'John Doe', 'id': 'user1', 'price': '100', 'seats': '1'}
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ride Plan'),
      ),
      body: isProfileComplete
          ? Column(
              children: [
                _rideDetailsForm(),
                SizedBox(height: 20),
                Text(
                  'Co-Travellers',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: coTravellers.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(coTravellers[index]['name']!),
                        subtitle: Text(
                            'Seats: ${coTravellers[index]['seats']} | Price: ${coTravellers[index]['price']}'),
                        onTap: () {
                          _showCoTravellerDetails(context, coTravellers[index]);
                        },
                      );
                    },
                  ),
                ),
                TextButton(
                  onPressed: () {
                    _showPublicationStats();
                  },
                  child: Text('See Your Publication Online'),
                ),
              ],
            )
          : Center(
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to profile completion screen
                },
                child: Text('Complete Your Profile'),
              ),
            ),
    );
  }

  Widget _rideDetailsForm() {
    return Card(
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              'Ride Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextFormField(
              initialValue: rideDetails['startLocation'],
              decoration: InputDecoration(labelText: 'Start Location'),
              onChanged: (value) {
                setState(() {
                  rideDetails['startLocation'] = value;
                });
              },
            ),
            TextFormField(
              initialValue: rideDetails['endLocation'],
              decoration: InputDecoration(labelText: 'End Location'),
              onChanged: (value) {
                setState(() {
                  rideDetails['endLocation'] = value;
                });
              },
            ),
            TextFormField(
              initialValue: rideDetails['date'],
              decoration: InputDecoration(labelText: 'Date'),
              onChanged: (value) {
                setState(() {
                  rideDetails['date'] = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showCoTravellerDetails(
      BuildContext context, Map<String, String> coTraveller) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(coTraveller['name']!),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Price: ${coTraveller['price']}'),
            Text('Seats: ${coTraveller['seats']}'),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Navigate to chat window
                Navigator.pop(context);
              },
              child: Text('Message'),
            ),
            ElevatedButton(
              onPressed: () {
                // Call functionality
              },
              child: Text('Call'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _cancelRide(context, coTraveller['name']!);
              },
              child: Text('Cancel'),
            ),
          ],
        ),
      ),
    );
  }

  void _cancelRide(BuildContext context, String coTravellerName) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Cancel Ride for $coTravellerName'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              decoration: InputDecoration(labelText: 'Reason for Cancellation'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Perform cancellation logic
              },
              child: Text('Confirm Cancellation'),
            ),
          ],
        ),
      ),
    );
  }

  void _showPublicationStats() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Publication Stats'),
        content: Text('Number of views and other stats here.'),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showReviewRequestPopup(String publisherName) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Review Ride'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Please leave a review for $publisherName'),
            TextFormField(
              decoration: InputDecoration(labelText: 'Your Review'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Save review logic
              },
              child: Text('Submit Review'),
            ),
          ],
        ),
      ),
    );
  }

  void _handleBooking(String publisherName) {
    setState(() {
      // Add booking logic here
    });
    _showReviewRequestPopup(publisherName);
  }
}
*/
