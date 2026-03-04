//netraj modified code

// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';

// class RideListScreen extends StatelessWidget {
//   const RideListScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final searchCriteria =
//         ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Rides from ${searchCriteria['from']} to ${searchCriteria['to']}",
//         ),
//       ),
//       body: FutureBuilder(
//         future: fetchRides(searchCriteria),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(
//               child: Text("Error: ${snapshot.error}"),
//             );
//           } else if (!snapshot.hasData || (snapshot.data as List).isEmpty) {
//             return const Center(child: Text("No rides found"));
//           }

//           final rides = snapshot.data as List<dynamic>;
//           return ListView.builder(
//             itemCount: rides.length,
//             itemBuilder: (context, index) {
//               final ride = rides[index];
//               return Card(
//                 margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 child: ListTile(
//                   title: Text(
//                     "From: ${ride['pickup_location']['name']} → To: ${ride['dropoff_location']['name']}",
//                   ),
//                   subtitle: Text(
//                     "Date: ${ride['journey_date']}\n"
//                     "Time: ${ride['journey_time']}\n"
//                     "Price: ₹${ride['price']['amount']}",
//                   ),
//                   trailing: Text(
//                     "${ride['remaining_seats']} seats left",
//                     style: const TextStyle(color: Colors.green),
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }

//   Future<List> fetchRides(Map criteria) async {
//     const String apiUrl =
//         "http://carpool.d3e6a7ehckd7eqcj.southeastasia.azurecontainer.io/search/routes";
//     try {
//       // Simplify the pickup and dropoff locations for partial matching
//       String simplifyLocation(String location) {
//         return location.split(',').first.trim(); // Use only the first part (e.g., "Baramati")
//       }

//       // Required parameters
//       final pickupLocation = simplifyLocation(criteria['from']);
//       final dropoffLocation = simplifyLocation(criteria['to']);

//       // Prepare query parameters with required fields
//       final queryParams = {
//         "pickup_location": pickupLocation,
//         "dropoff_location": dropoffLocation,
//       };

//       // Add optional parameters only if they exist
//       if (criteria['date'] != null) {
//         queryParams["journey_date"] = criteria['date'].toIso8601String().split('T')[0];
//       }

//       if (criteria['time'] != null) {
//         final time = criteria['time'];
//         queryParams["journey_time"] = 
//             '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
//       }

//       if (criteria['min_passengers'] != null) {
//         queryParams["min_seats"] = criteria['min_passengers'];
//       }

//       if (criteria['max_price'] != null) {
//         queryParams["max_price"] = criteria['max_price'];
//       }

//       print("Request URL: $apiUrl");
//       print("Query Params: $queryParams");

//       final response = await Dio().get(
//         apiUrl,
//         queryParameters: queryParams,
//         options: Options(
//           headers: {
//             "Content-Type": "application/json",
//           },
//         ),
//       );

//       print("-----------------------------------------");
//       print(response.data);
      
//       if (response.statusCode == 200) {
//         return response.data as List;
//       } else {
//         throw Exception(
//             "Unexpected status code: ${response.statusCode}\n${response.data}");
//       }
//     } on DioException catch (e) {
//       print("Error fetching rides: $e");
//       throw Exception("Failed to fetch rides. Please try again later.");
//     }
//   }
// }



// import 'package:flutter/material.dart';

// class RideListScreen extends StatelessWidget {
//   const RideListScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.red),
//           onPressed: () {},
//         ),
//         title: const Text(
//           'Baramati to Pune',
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
//         ),
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(24),
//           child: Padding(
//             padding: const EdgeInsets.only(left: 16, bottom: 8),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Today, 1 Passenger',
//                 style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
//               ),
//             ),
//           ),
//         ),
//       ),
//       body: ListView(
//         padding: const EdgeInsets.all(16),
//         children: [
//           buildRideCard(
//             timeStart: '03:15 PM',
//             timeEnd: '05:30 PM',
//             from: 'Baramati',
//             to: 'Swargate, Pune',
//             price: 400,
//             driverName: 'Tanishk',
//           ),
//           buildRideCard(
//             timeStart: '03:15 PM',
//             timeEnd: '05:30 PM',
//             from: 'Baramati',
//             to: 'Pimpri-Chinchwad, Pune',
//             price: 400,
//             driverName: 'Atharwa',
//           ),
//           buildRideCard(
//             timeStart: '09:00 PM',
//             timeEnd: '11:00 PM',
//             from: 'Baramati',
//             to: 'Hadapsar, Pune',
//             price: 500,
//             driverName: 'Mayur',
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildRideCard({
//     required String timeStart,
//     required String timeEnd,
//     required String from,
//     required String to,
//     required int price,
//     required String driverName,
//   }) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Text(
//                   timeStart,
//                   style: const TextStyle(
//                       fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 const Spacer(),
//                 Text(
//                   'Rs: $price',
//                   style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.red),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Column(
//                   children: [
//                     Icon(Icons.circle, size: 12, color: Colors.red),
//                     Container(
//                       height: 30,
//                       width: 2,
//                       color: Colors.grey.shade400,
//                     ),
//                     Icon(Icons.circle_outlined, size: 12, color: Colors.red),
//                   ],
//                 ),
//                 const SizedBox(width: 8),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       from,
//                       style: const TextStyle(
//                           fontSize: 14, fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 16),
//                     Text(
//                       to,
//                       style: const TextStyle(
//                           fontSize: 14, fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const Divider(height: 24, thickness: 1),
//             Row(
//               children: [
//                 const CircleAvatar(
//                   backgroundColor: Colors.grey,
//                   radius: 20,
//                   child: Icon(Icons.person, color: Colors.white),
//                 ),
//                 const SizedBox(width: 12),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       driverName,
//                       style: const TextStyle(fontSize: 16),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       '10 mins away',
//                       style:
//                           TextStyle(fontSize: 14, color: Colors.grey.shade600),
//                     ),
//                   ],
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
import 'package:dio/dio.dart';
import 'package:outstation_app/screens/Home/Search/ride_detail.dart';
import 'package:outstation_app/services/auth-service.dart';

class RideListScreen extends StatelessWidget {
  const RideListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final searchCriteria =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Rides from ${searchCriteria['from']} to ${searchCriteria['to']}",
        ),
      ),
      body: FutureBuilder(
        future: fetchRides(searchCriteria),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text("Error: ${snapshot.error}"),
            );
          } else if (!snapshot.hasData || (snapshot.data as List).isEmpty) {
            return const Center(child: Text("No rides found"));
          }

          final rides = snapshot.data as List<dynamic>;
          return ListView.builder(
            itemCount: rides.length,
            itemBuilder: (context, index) {
              final ride = rides[index];
              // return Card(
              //   margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //   child: ListTile(
              //     title: Text(
              //       "From: ${ride['pickup_location']['name']} → To: ${ride['dropoff_location']['name']}",
              //     ),
              //     subtitle: Text(
              //       "Date: ${ride['journey_date']}\n"
              //       "Time: ${ride['journey_time']}\n"
              //       "Price: ₹${ride['price']['amount']}",
              //     ),
              //     trailing: Text(
              //       "${ride['remaining_seats']} seats left",
              //       style: const TextStyle(color: Colors.green),
              //     ),
              //   ),
              // );
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(
                    "From: ${ride['pickup_location']['name']} → To: ${ride['dropoff_location']['name']}",
                  ),
                  subtitle: Text(
                    "Date: ${ride['journey_date']}\n"
                    "Time: ${ride['journey_time']}\n"
                    "Price: ₹${ride['price']['amount']}",
                  ),
                  trailing: Text(
                    "${ride['remaining_seats']} seats left",
                    style: const TextStyle(color: Colors.green),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RideDetailScreen(routeId: ride['_id']),
                      ),
                    );
                  },
                ),
              );

            },
          );
        },
      ),
    );
  }

//   Future<List<dynamic>> fetchRides(Map<String, dynamic> criteria) async {
//   const String apiUrl =
//       "http://carpool.d3e6a7ehckd7eqcj.southeastasia.azurecontainer.io/search/routes";
//   try {
//     final token = await AuthService().getToken();
//     if (token == null) throw Exception("User not authenticated.");

//     final formattedTime = criteria['time'] != null
//         ? "${criteria['time'].hour.toString().padLeft(2, '0')}:${criteria['time'].minute.toString().padLeft(2, '0')}"
//         : null;

//     // final queryParams = {
//     //   "pickup_location": criteria['from'],
//     //   "dropoff_location": criteria['to'],
//     //   "journey_date": criteria['date']?.toIso8601String().split('T')[0],
//     //   if (formattedTime != null) "journey_time": formattedTime,
//     //   if (criteria['min_passengers'] != null)
//     //     "min_passengers": criteria['min_passengers'],
//     //   if (criteria['max_price'] != null) "max_price": criteria['max_price'],
//     // };

//     final queryParams = {
//   "pickup_location": criteria['from'],
//   "dropoff_location": criteria['to'],
//   "journey_date": criteria['date']?.toIso8601String().split('T')[0],
//   "journey_time": formattedTime,
//   if (criteria['pickup_lat'] != null) "pickup_lat": criteria['pickup_lat'],
//   if (criteria['pickup_lon'] != null) "pickup_lon": criteria['pickup_lon'],
//   if (criteria['dropoff_lat'] != null) "dropoff_lat": criteria['dropoff_lat'],
//   if (criteria['dropoff_lon'] != null) "dropoff_lon": criteria['dropoff_lon'],
// };

//     print("Request URL: $apiUrl");
//     print("Query Params: $queryParams");

//     final response = await Dio().get(
//       apiUrl,
//       queryParameters: queryParams,
//       options: Options(
//         headers: {
//           "Authorization": "Bearer $token",
//         },
//       ),
//     );

//     print(response.statusCode);
//     print(response.data);

//     if (response.statusCode == 200) {
//       return response.data as List<dynamic>;
//     } else {
//       throw Exception(
//           "Unexpected response: ${response.statusCode} - ${response.data}");
//     }
//   } catch (e) {
//     if (e is DioException && e.response?.statusCode == 500) {
//       print("Server error: ${e.response?.data}");
//     }
//     throw Exception("Error fetching rides: $e");
//   }
// }

// Future<List> fetchRides(Map criteria) async {
//   const String apiUrl =
//       "http://carpool.d3e6a7ehckd7eqcj.southeastasia.azurecontainer.io/search/routes";
//   try {
//     final token = await AuthService().getToken();
//     if (token == null) {
//       throw Exception("User not authenticated. Token is missing.");
//     }

//     // Simplify the pickup and dropoff locations for partial matching
//     String simplifyLocation(String location) {
//       return location.split(',').first.trim(); // Use only the first part (e.g., "Baramati")
//     }

//     final pickupLocation = simplifyLocation(criteria['from']);
//     final dropoffLocation = simplifyLocation(criteria['to']);

//     // Format the time string manually
//     final time = criteria['time'];
//     final formattedTime = time != null
//         ? '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}'
//         : null;

//     // Prepare query parameters
//     final queryParams = {
//       "pickup_location": pickupLocation,
//       "dropoff_location": dropoffLocation,
//       "journey_date": criteria['date']?.toIso8601String().split('T')[0],
//       if (formattedTime != null) "journey_time": formattedTime,
//       if (criteria['min_passengers'] != null)
//         "min_seats": criteria['min_passengers'],
//       if (criteria['max_price'] != null) "max_price": criteria['max_price'],
//     };

//     print("Request URL: $apiUrl");
//     print("Query Params: $queryParams");

//     final response = await Dio().get(
//       apiUrl,
//       queryParameters: queryParams,
//       options: Options(
//         headers: {
//           "Authorization": "Bearer $token",
//           "Content-Type": "application/json",
//         },
//       ),
//     );
//     print("-----------------------------------------");
//     print(response.data);
//     if (response.statusCode == 200) {
//       return response.data as List;
//     } else {
//       throw Exception(
//           "Unexpected status code: ${response.statusCode}\n${response.data}");
//     }
//   } on DioException catch (e) {
//     print("Error fetching rides: $e");
//     throw Exception("Failed to fetch rides. Please try again later.");
//   }
// }

Future<List> fetchRides(Map criteria) async {
  const String apiUrl =
      "https://carpoolfastapi-build-tag-13.onrender.com/search/routes";
  try {
    final token = await AuthService().getToken();
    if (token == null) {
      throw Exception("User not authenticated. Token is missing.");
    }

    // Simplify the pickup and dropoff locations for partial matching
    String simplifyLocation(String location) {
      return location.split(',').first.trim();
    }

    final pickupLocation = simplifyLocation(criteria['from']);
    final dropoffLocation = simplifyLocation(criteria['to']);

    // Prepare query parameters
    final queryParams = {
      "pickup_location": pickupLocation,
      "dropoff_location": dropoffLocation,
      "journey_date": criteria['date']?.toIso8601String().split('T')[0],
    };

    print("Request URL: $apiUrl");
    print("Query Params: $queryParams");

    final response = await Dio().get(
      apiUrl,
      queryParameters: queryParams,
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      ),
    );

    if (response.statusCode == 200) {
      final rides = response.data as List;
      final journeyTime = criteria['time'];

      // Sort rides based on journey_time
      if (journeyTime != null) {
        rides.sort((a, b) {
          final timeA = a['journey_time'];
          final timeB = b['journey_time'];
          return timeA.compareTo(timeB);
        });
      }
      return rides;
    } else {
      throw Exception(
          "Unexpected status code: ${response.statusCode}\n${response.data}");
    }
  } on DioException catch (e) {
    print("Error fetching rides: $e");
    throw Exception("Failed to fetch rides. Please try again later.");
  }
}




}


