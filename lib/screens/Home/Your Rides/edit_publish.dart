// import 'package:flutter/material.dart';

// class EditRideScreen extends StatefulWidget {
//   @override
//   _EditRideScreenState createState() => _EditRideScreenState();
// }

// class _EditRideScreenState extends State<EditRideScreen> {
//   bool isLoading = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Edit your publication"),
//       ),
//       body: isLoading
//           ? Center(child: CircularProgressIndicator())
//           : ListView(
//               padding: EdgeInsets.all(16.0),
//               children: [
//                 Text(
//                   "You already have a booking for this ride. You can edit: the approval mode, the number of seats and the ride details.",
//                   style: TextStyle(fontSize: 16.0),
//                 ),
//                 SizedBox(height: 20.0),
//                 ListTile(
//                   title: Text("Itinerary details"),
//                   trailing: Icon(Icons.arrow_forward_ios),
//                   onTap: () {},
//                 ),
//                 ListTile(
//                   title: Text("Route Map"),
//                   trailing: Icon(Icons.arrow_forward_ios),
//                   onTap: () {},
//                 ),
//                 ListTile(
//                   title: Text("Price"),
//                   subtitle: Text("Passengers will pay in cash."),
//                   trailing: Icon(Icons.arrow_forward_ios),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => PriceScreen(),
//                       ),
//                     );
//                   },
//                 ),
//                 ListTile(
//                   title: Text("Seats and options"),
//                   trailing: Icon(Icons.arrow_forward_ios),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => SeatsOptionsScreen(),
//                       ),
//                     );
//                   },
//                 ),
//                 ListTile(
//                   title: Text("Boost booking requests"),
//                   trailing: Icon(Icons.arrow_forward_ios),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => BoostBookingScreen(),
//                       ),
//                     );
//                   },
//                 ),
//                 SizedBox(height: 20.0),
//                 Divider(),
//                 ListTile(
//                   title: Text(
//                     "Cancel your ride",
//                     style: TextStyle(color: Colors.red),
//                   ),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => CancelRideScreen(),
//                       ),
//                     );
//                   },
//                 ),
//                 ListTile(
//                   title: Text("Duplicate your publication"),
//                   onTap: () {},
//                 ),
//                 ListTile(
//                   title: Text("Publish your return ride"),
//                   onTap: () {},
//                 ),
//               ],
//             ),
//     );
//   }
// }

// class PriceScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Edit Price"),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Set the price for the ride:", style: TextStyle(fontSize: 18)),
//             SizedBox(height: 10),
//             TextField(
//               decoration: InputDecoration(
//                 labelText: "Price",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {},
//               child: Text("Save"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class SeatsOptionsScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Edit Seats and Options"),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Edit the number of seats and options:", style: TextStyle(fontSize: 18)),
//             SizedBox(height: 10),
//             TextField(
//               decoration: InputDecoration(
//                 labelText: "Number of Seats",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {},
//               child: Text("Save"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class BoostBookingScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Boost Booking Requests"),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Boost your ride to get more booking requests:", style: TextStyle(fontSize: 18)),
//             SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: () {},
//               child: Text("Boost Ride"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class CancelRideScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Cancel Your Ride"),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Are you sure you want to cancel your ride?",
//               style: TextStyle(fontSize: 18),
//             ),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 ElevatedButton(
//                   onPressed: () {},
//                   child: Text("Yes, Cancel"),
//                 ),
//                 OutlinedButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   child: Text("No, Go Back"),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../services/auth-service.dart';

class EditRideScreen extends StatefulWidget {
  final String routeId;
  final bool
      hasBookings; // Add this parameter to track if the ride has bookings

  const EditRideScreen({
    super.key,
    required this.routeId,
    required this.hasBookings,
  });

  @override
  _EditRideScreenState createState() => _EditRideScreenState();
}

class _EditRideScreenState extends State<EditRideScreen> {
  final AuthService _authService = AuthService();
  bool isLoading = false;
  String? errorMessage;

  Future<void> updateRoute(Map<String, dynamic> updatedData) async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final token = await _authService.getToken();
      if (token == null) throw Exception('No authentication token found');

      final response = await http.put(
        Uri.parse(
            'https://carpoolfastapi-build-tag-13.onrender.com/publisher/route/${widget.routeId}'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode(updatedData),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Route updated successfully')),
        );
        Navigator.pop(
            context, true); // Return true to indicate successful update
      } else {
        throw Exception('Failed to update route: ${response.body}');
      }
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating route: $errorMessage')),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit your publication"),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              if (widget.hasBookings) ...[
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.orange[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "You already have bookings for this ride. You can edit: the approval mode, the number of seats, and other ride details, but cannot modify the itinerary.",
                    style: TextStyle(fontSize: 16.0, color: Colors.deepOrange),
                  ),
                ),
                const SizedBox(height: 20.0),
              ],
              ListTile(
                title: const Text("Itinerary details"),
                trailing: const Icon(Icons.arrow_forward_ios),
                enabled: !widget.hasBookings,
                onTap: () {
                  if (!widget.hasBookings) {
                    Navigator.pushNamed(context, '/iternary_details');
                  }
                },
              ),
              ListTile(
                title: const Text("Price"),
                subtitle: const Text("Passengers will pay in cash."),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PriceScreen()),
                  );
                },
              ),
              ListTile(
                title: const Text("Seats and options"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SeatsOptionsScreen()),
                  );
                },
              ),
              ListTile(
                title: const Text("Boost booking requests"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => BoostBookingRequestScreen()),
                  );
                },
              ),
              const SizedBox(height: 20.0),
              const Divider(),
              ListTile(
                title: const Text(
                  "Cancel your ride",
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          CancelRideScreen(rideId: widget.routeId),
                    ),
                  );

                  if (result == true) {
                    // If ride was canceled, navigate back to "Your Rides" screen
                    Navigator.pop(
                        context, true); // Notify "Your Rides" to refresh
                  }
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) =>
                  //         CancelRideScreen(rideId: widget.routeId),
                  //   ),
                  // );
                },
              ),
            ],
          ),
          if (isLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}

class PriceScreen extends StatefulWidget {
  const PriceScreen({super.key});

  @override
  _PriceScreenState createState() => _PriceScreenState();
}

class _PriceScreenState extends State<PriceScreen> {
  int basePrice = 200;
  int baramatiToSaswadPrice = 140;
  int saswadToPunePrice = 60;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit price per seat")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.remove_circle_outline),
                onPressed: () {
                  setState(() {
                    if (basePrice > 0) basePrice--;
                  });
                },
              ),
              Text(
                "₹$basePrice",
                style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
              ),
              IconButton(
                icon: Icon(Icons.add_circle_outline),
                onPressed: () {
                  setState(() {
                    basePrice++;
                  });
                },
              ),
            ],
          ),
          Divider(),
          ListTile(
            title: Text("Baramati to Saswad"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.remove_circle_outline),
                  onPressed: () {
                    setState(() {
                      if (baramatiToSaswadPrice > 0) baramatiToSaswadPrice--;
                    });
                  },
                ),
                Text("₹$baramatiToSaswadPrice"),
                IconButton(
                  icon: Icon(Icons.add_circle_outline),
                  onPressed: () {
                    setState(() {
                      baramatiToSaswadPrice++;
                    });
                  },
                ),
              ],
            ),
          ),
          ListTile(
            title: Text("Saswad to Pune"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.remove_circle_outline),
                  onPressed: () {
                    setState(() {
                      if (saswadToPunePrice > 0) saswadToPunePrice--;
                    });
                  },
                ),
                Text("₹$saswadToPunePrice"),
                IconButton(
                  icon: Icon(Icons.add_circle_outline),
                  onPressed: () {
                    setState(() {
                      saswadToPunePrice++;
                    });
                  },
                ),
              ],
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                // Save logic
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("Save", style: TextStyle(fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }
}

class SeatsOptionsScreen extends StatefulWidget {
  const SeatsOptionsScreen({super.key});

  @override
  _SeatsOptionsScreenState createState() => _SeatsOptionsScreenState();
}

class _SeatsOptionsScreenState extends State<SeatsOptionsScreen> {
  int passengers = 4; // Initial number of passengers
  bool instantBooking = false; // Instant booking toggle state

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Passenger options")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Passengers",
              style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: Icon(Icons.remove_circle_outline, color: Colors.blue),
                  onPressed: () {
                    setState(() {
                      if (passengers > 1) passengers--;
                    });
                  },
                ),
                Text(
                  "$passengers",
                  style: TextStyle(fontSize: 18.0),
                ),
                IconButton(
                  icon: Icon(Icons.add_circle_outline, color: Colors.blue),
                  onPressed: () {
                    setState(() {
                      passengers++;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 20.0),
            Divider(),
            CheckboxListTile(
              title: Text(
                "Instant Booking",
                style: TextStyle(fontSize: 16.0),
              ),
              subtitle: Text(
                "Passengers can instantly book your ride",
                style: TextStyle(color: Colors.grey),
              ),
              value: instantBooking,
              onChanged: (bool? value) {
                setState(() {
                  instantBooking = value ?? false;
                });
              },
            ),
            Divider(),
            SizedBox(height: 20.0),
            Text(
              "Additional details",
              style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10.0),
            Container(
              padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Text(
                "Flexible about where and when to meet? Not taking the motorway? Got limited space in your boot? Keep passengers in the loop.",
                style: TextStyle(color: Colors.grey[700]),
              ),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                // Handle save action
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}

class BoostBookingRequestScreen extends StatelessWidget {
  const BoostBookingRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Boost Booking Requests")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Boost your ride", style: TextStyle(fontSize: 18.0)),
            SizedBox(height: 10.0),
            Text("Boosting will make your ride more visible to others."),
            SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                // Handle boosting
              },
              child: Text("Boost Now"),
            ),
          ],
        ),
      ),
    );
  }
}

class CancelRideScreen extends StatefulWidget {
  final String rideId;

  const CancelRideScreen({super.key, required this.rideId});

  @override
  _CancelRideScreenState createState() => _CancelRideScreenState();
}

class _CancelRideScreenState extends State<CancelRideScreen> {
  final AuthService _authService = AuthService();
  bool isLoading = false;
  String? errorMessage;

  Future<void> cancelRide() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final token = await _authService.getToken();
      if (token == null) throw Exception('No authentication token found');

      // Step 1: Fetch ride details
      final rideResponse = await http.get(
        Uri.parse(
            'https://carpoolfastapi-build-tag-13.onrender.com/rides/${widget.rideId}'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (rideResponse.statusCode != 200) {
        throw Exception('Failed to fetch ride details: ${rideResponse.body}');
      }

      final rideData = json.decode(rideResponse.body);
      final totalBookings = rideData['total_bookings'];
      final routeId = rideData['_id'];

      // Step 2: Check if there are existing bookings
      if (totalBookings > 0) {
        setState(() {
          errorMessage = 'Cannot cancel the ride. There are existing bookings.';
        });
        return;
      }

      // Step 3: Proceed to cancel the ride
      final cancelResponse = await http.delete(
        Uri.parse(
            'https://carpoolfastapi-build-tag-13.onrender.com/publisher/route/$routeId'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (cancelResponse.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ride canceled successfully')),
        );
        Navigator.pop(context, true); // Indicate successful cancellation
      } else {
        throw Exception('Failed to cancel the ride: ${cancelResponse.body}');
      }

      Navigator.pop(context, true);
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error deleting the ride.')),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cancel Ride"),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (errorMessage != null)
                  Text(
                    errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                const SizedBox(height: 20.0),
                ElevatedButton(
                  onPressed: isLoading ? null : cancelRide,
                  child: const Text("Confirm Cancel Ride"),
                ),
              ],
            ),
          ),
          if (isLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}
