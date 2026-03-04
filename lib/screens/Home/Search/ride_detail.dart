// import 'package:flutter/material.dart';

// class RideDetailScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {},
//         ),
//         title: Text(
//           'Mon 12 July',
//           style: TextStyle(color: Colors.black, fontSize: 20),
//         ),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Total price for 1 passenger',
//               style: TextStyle(color: Colors.grey, fontSize: 16),
//             ),
//             SizedBox(height: 4),
//             Text(
//               'Rs: 600',
//               style: TextStyle(
//                 color: Colors.red,
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             SizedBox(height: 20),
//             Row(
//               children: [
//                 Column(
//                   children: [
//                     Icon(Icons.circle, color: Colors.red, size: 12),
//                     Container(
//                       width: 1,
//                       height: 40,
//                       color: Colors.grey,
//                     ),
//                     Icon(Icons.circle, color: Colors.green, size: 12),
//                   ],
//                 ),
//                 SizedBox(width: 10),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Text(
//                           '05:00 PM',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         SizedBox(width: 10),
//                         Text('Baramati'),
//                       ],
//                     ),
//                     Text(
//                       '8.7 km from your departure',
//                       style: TextStyle(color: Colors.orange, fontSize: 12),
//                     ),
//                     SizedBox(height: 20),
//                     Row(
//                       children: [
//                         Text(
//                           '07:00 PM',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         SizedBox(width: 10),
//                         Text('Swargate'),
//                       ],
//                     ),
//                     Text(
//                       '8.7 km from your departure',
//                       style: TextStyle(color: Colors.orange, fontSize: 12),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             Divider(),
//             Row(
//               children: [
//                 CircleAvatar(
//                   radius: 25,
//                   backgroundColor: Colors.grey[300],
//                   child: Icon(Icons.person, size: 30, color: Colors.grey[700]),
//                 ),
//                 SizedBox(width: 10),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Atharwa',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     Row(
//                       children: [
//                         Icon(Icons.star, color: Colors.orange, size: 16),
//                         Text('4.5/5 - 13 ratings'),
//                       ],
//                     ),
//                   ],
//                 ),
//                 Spacer(),
//                 Icon(Icons.arrow_forward_ios, size: 16),
//               ],
//             ),
//             Divider(),
//             Row(
//               children: [
//                 Icon(Icons.people, color: Colors.grey),
//                 SizedBox(width: 10),
//                 Text('Max, 2 in the back seats'),
//               ],
//             ),
//             SizedBox(height: 10),
//             Text('CULTUS 2006'),
//             Text('White', style: TextStyle(color: Colors.grey)),
//             Spacer(),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.share, color: Colors.grey),
//                 SizedBox(width: 10),
//                 Icon(Icons.favorite_border, color: Colors.grey),
//               ],
//             ),
//             SizedBox(height: 20),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.yellow[700],
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30),
//                   ),
//                 ),
//                 onPressed: () {},
//                 child: Text(
//                   'Request for ride',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// //working but no proper ui
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';

// class RideDetailScreen extends StatelessWidget {
//   final String routeId;

//   RideDetailScreen({required this.routeId});

//   Future<Map<String, dynamic>> fetchRideDetails(String routeId) async {
//     const String apiUrl = "http://carpool.d3e6a7ehckd7eqcj.southeastasia.azurecontainer.io/search/routes";
//     try {
//       final response = await Dio().get('$apiUrl/$routeId');
//       if (response.statusCode == 200) {
//         return response.data as Map<String, dynamic>;
//       } else {
//         throw Exception("Failed to fetch ride details.");
//       }
//     } catch (e) {
//       throw Exception("Error: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: const Text(
//           'Ride Details',
//           style: TextStyle(color: Colors.black),
//         ),
//         iconTheme: const IconThemeData(color: Colors.black),
//       ),
//       body: FutureBuilder(
//         future: fetchRideDetails(routeId),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(child: Text("Error: ${snapshot.error}"));
//           } else if (!snapshot.hasData) {
//             return const Center(child: Text("No data found."));
//           }

//           final ride = snapshot.data as Map<String, dynamic>;
//           return Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "From: ${ride['pickup_location']['name']} → To: ${ride['dropoff_location']['name']}",
//                   style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 10),
//                 Text("Journey Date: ${ride['journey_date']}"),
//                 Text("Journey Time: ${ride['journey_time']}"),
//                 Text("Price: ₹${ride['price']['amount']}"),
//                 Text("Remaining Seats: ${ride['remaining_seats']}"),
//                 const Divider(height: 20),
//                 Text("Driver: ${ride['publisher_name']}"),
//                 const Spacer(),
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.pushNamed(context, '/ride_booked');
//                     // Handle ride request
//                   },
//                   child: const Text("Request Ride"),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:outstation_app/services/auth-service.dart';

class RideDetailScreen extends StatefulWidget {
  final String routeId;

  const RideDetailScreen({super.key, required this.routeId});

  @override
  _RideDetailScreenState createState() => _RideDetailScreenState();
}

class _RideDetailScreenState extends State<RideDetailScreen> {
  final TextEditingController _passengersController =
      TextEditingController(text: '1');
  final TextEditingController _instructionsController = TextEditingController();
  bool _isLoading = false;
  final bool _showBookingForm = false;

  Future<Map<String, dynamic>> fetchRideDetails(String routeId) async {
    const String apiUrl =
        "https://carpoolfastapi-build-tag-13.onrender.com/search/routes";
    try {
      final response = await Dio().get('$apiUrl/$routeId');
      if (response.statusCode == 200) {
        return response.data as Map<String, dynamic>;
      } else {
        throw Exception("Failed to fetch ride details.");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  Future<void> _bookRide() async {
    setState(() => _isLoading = true);

    try {
      final result = await AuthService().bookRide(
        routeId: widget.routeId,
        numPassengers: int.parse(_passengersController.text),
        specialInstructions: _instructionsController.text,
      );

      setState(() => _isLoading = false);

      if (result != null) {
        Navigator.pushReplacementNamed(context, '/ride_booked');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Failed to book ride. Please try again.')),
        );
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  void _showBookingDialog(BuildContext context, Map<String, dynamic> ride) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext bc) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Book Your Ride',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: _passengersController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Number of Passengers',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: _instructionsController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Special Instructions (Optional)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.note_alt_outlined),
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[300],
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _bookRide,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: _isLoading
                          ? SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text('Book Now'),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: fetchRideDetails(widget.routeId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("No data found."));
          }

          final ride = snapshot.data as Map<String, dynamic>;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200.0,
                floating: false,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    "Ride Details",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.blue, Colors.blue.shade800],
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.directions_car,
                        size: 80,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.location_on, color: Colors.blue),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          ride['pickup_location']['name'],
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          ride['pickup_location']
                                                  ['description'] ??
                                              '',
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: Row(
                                  children: [
                                    SizedBox(width: 12),
                                    Container(
                                      width: 2,
                                      height: 30,
                                      color: Colors.grey[300],
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.location_on, color: Colors.red),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          ride['dropoff_location']['name'],
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          ride['dropoff_location']
                                                  ['description'] ??
                                              '',
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              _buildInfoRow(
                                Icons.calendar_today,
                                "Journey Date",
                                ride['journey_date'],
                              ),
                              Divider(),
                              _buildInfoRow(
                                Icons.access_time,
                                "Journey Time",
                                ride['journey_time'],
                              ),
                              Divider(),
                              _buildInfoRow(
                                Icons.attach_money,
                                "Price",
                                "₹${ride['price']['amount']}",
                              ),
                              Divider(),
                              _buildInfoRow(
                                Icons.airline_seat_recline_normal,
                                "Remaining Seats",
                                "${ride['remaining_seats']}",
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: Colors.grey[200],
                                    child: Icon(
                                      Icons.person,
                                      color: Colors.blue,
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Driver",
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 12,
                                        ),
                                      ),
                                      Text(
                                        ride['publisher_name'],
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: ElevatedButton(
            onPressed: () => _showBookingDialog(context, {}),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              'Book This Ride',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 20),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _passengersController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }
}
