// // import 'package:flutter/material.dart';

// // import '../../../services/auth-service.dart';
// // import '../Profile/AddCar/add_vehicle_screen.dart';
// // import 'drop_screen.dart';

// // // Replace with the actual import path
// // // Replace with your Add Vehicle screen path
// // // Replace with your Drop Screen path

// // class PublishSelectVehicle extends StatefulWidget {
// //   @override
// //   _PublishSelectVehicleState createState() => _PublishSelectVehicleState();
// // }

// // class _PublishSelectVehicleState extends State<PublishSelectVehicle> {
// //   final AuthService _authService = AuthService();
// //   List<Map<String, dynamic>> _vehicles = [];
// //   bool _isLoading = true;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _fetchVehicles();
// //   }

// //   Future<void> _fetchVehicles() async {
// //     try {
// //       final vehicles = await _authService.fetchUserCars();
// //       setState(() {
// //         _vehicles = vehicles ?? [];
// //         _isLoading = false;
// //       });
// //     } catch (e) {
// //       print('Error fetching vehicles: $e');
// //       setState(() {
// //         _isLoading = false;
// //       });
// //     }
// //   }

// //   void _navigateToAddVehicle() {
// //     Navigator.push(
// //       context,
// //       MaterialPageRoute(builder: (context) => AddVehicleScreen()),
// //     ).then((_) {
// //       // Refresh the vehicle list after adding a vehicle
// //       _fetchVehicles();
// //     });
// //   }

// //   void _selectVehicle(Map<String, dynamic> vehicle) {
// //     Navigator.push(
// //       context,
// //       MaterialPageRoute(
// //         builder: (context) => PublishRideScreen(
// //           selectedVehicle: vehicle,
// //         ),
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('Select Vehicle'),
// //       ),
// //       body: _isLoading
// //           ? Center(child: CircularProgressIndicator())
// //           : _vehicles.isEmpty
// //               ? Center(
// //                   child: Column(
// //                     mainAxisAlignment: MainAxisAlignment.center,
// //                     children: [
// //                       Text('No vehicles found.'),
// //                       SizedBox(height: 20),
// //                       ElevatedButton(
// //                         onPressed: _navigateToAddVehicle,
// //                         child: Text('Add Vehicle'),
// //                       ),
// //                     ],
// //                   ),
// //                 )
// //               : ListView.builder(
// //                   itemCount: _vehicles.length,
// //                   itemBuilder: (context, index) {
// //                     final vehicle = _vehicles[index];
// //                     return Card(
// //                       child: ListTile(
// //                         leading: Icon(Icons.directions_car, color: Colors.blue),
// //                         title: Text(vehicle['name'] ?? 'Unnamed Vehicle'),
// //                         subtitle:
// //                             Text('Model: ${vehicle['model'] ?? 'Unknown'}'),
// //                         trailing: Icon(Icons.arrow_forward_ios),
// //                         onTap: () => _selectVehicle(vehicle),
// //                       ),
// //                     );
// //                   },
// //                 ),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: _navigateToAddVehicle,
// //         child: Icon(Icons.add),
// //         tooltip: 'Add Vehicle',
// //       ),
// //     );
// //   }
// // }

/*
import 'package:flutter/material.dart';
import '../../../services/auth-service.dart';
import '../Profile/AddCar/add_vehicle_screen.dart';
import 'drop_screen.dart';
//import 'publish_ride_screen.dart';

class PublishSelectVehicle extends StatefulWidget {
  @override
  _PublishSelectVehicleState createState() => _PublishSelectVehicleState();
}

class _PublishSelectVehicleState extends State<PublishSelectVehicle> {
  final AuthService _authService = AuthService();
  List<Map<String, dynamic>> _vehicles = [];
  Map<String, dynamic>? _selectedVehicle;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchVehicles();
  }

  /// Fetch the list of vehicles from the backend.
  Future<void> _fetchVehicles() async {
    try {
      final vehicles = await _authService.fetchUserCars();
      setState(() {
        _vehicles = vehicles ?? [];
        _isLoading = false;
      });
    } catch (e) {
      print('Error fetching vehicles: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  /// Navigate to the "Add Vehicle" screen and refresh the vehicle list on return.
  void _navigateToAddVehicle() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddVehicleScreen()),
    ).then((_) {
      _fetchVehicles(); // Refresh vehicles after returning.
    });
  }

  /// Navigate to the "Publish Ride" screen with the selected vehicle.
  void _navigateToPublishRide() {
    if (_selectedVehicle != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PublishRideScreen(
            selectedVehicle: _selectedVehicle!,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please select a vehicle!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Vehicle'),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _vehicles.isEmpty
              ? _buildEmptyState()
              : _buildVehicleList(),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddVehicle,
        child: Icon(Icons.add),
        tooltip: 'Add Vehicle',
      ),
    );
  }

  /// Build the "No Vehicles Found" state.
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'No vehicles found.',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: _navigateToAddVehicle,
            child: Text('Add Vehicle'),
          ),
        ],
      ),
    );
  }

  /// Build the list of vehicles fetched from the backend.
  Widget _buildVehicleList() {
    return ListView.builder(
      itemCount: _vehicles.length,
      itemBuilder: (context, index) {
        final vehicle = _vehicles[index];
        return Card(
          child: ListTile(
            leading: Icon(Icons.directions_car, color: Colors.blue),
            title: Text(vehicle['name'] ?? 'Unnamed Vehicle'),
            subtitle: Text('Model: ${vehicle['model'] ?? 'Unknown'}'),
            trailing: Radio<Map<String, dynamic>>(
              value: vehicle,
              groupValue: _selectedVehicle,
              onChanged: (value) {
                setState(() {
                  _selectedVehicle = value;
                });
              },
            ),
            onTap: () {
              setState(() {
                _selectedVehicle = vehicle;
              });
            },
          ),
        );
      },
    );
  }
}
*/

//working but not always fetching the data
// import 'package:flutter/material.dart';
// import '../../../services/auth-service.dart';
// import '../Profile/AddCar/add_vehicle_screen.dart';
// import 'drop_screen.dart';
// import 'route_publishing_coordinator.dart';

// class PublishSelectVehicle extends StatefulWidget {
//   @override
//   _PublishSelectVehicleState createState() => _PublishSelectVehicleState();
// }

// class _PublishSelectVehicleState extends State<PublishSelectVehicle> {
//   final AuthService _authService = AuthService();
//   final RoutePublishingCoordinator _coordinator = RoutePublishingCoordinator();
//   List<Map<String, dynamic>> _vehicles = [];
//   Map<String, dynamic>? _selectedVehicle;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchVehicles();
//   }

//   Future<void> _fetchVehicles() async {
//     try {
//       final vehicles = await _authService.fetchUserCars();
//       setState(() {
//         _vehicles = vehicles ?? [];
//         _isLoading = false;
//       });
//     } catch (e) {
//       print('Error fetching vehicles: $e');
//       setState(() {
//         _isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to fetch vehicles. Please try again.')),
//       );
//     }
//   }

//   void _navigateToAddVehicle() async {
//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => AddVehicleScreen()),
//     );
//     if (result == true) {
//       _fetchVehicles(); // Refresh vehicles after adding a new one
//     }
//   }

//   void _navigateToPublishRide() {
//     if (_selectedVehicle != null) {
//       // Store the selected vehicle in the coordinator
//       _coordinator.updateVehicle(vehicle: _selectedVehicle!);

//       // Navigate to the location selection screen
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => PublishRideScreen(
//             selectedVehicle: _selectedVehicle!,
//           ),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Please select a vehicle to continue')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Select Vehicle'),
//         elevation: 0,
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: _isLoading
//           ? Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 Expanded(
//                   child: _vehicles.isEmpty
//                       ? _buildEmptyState()
//                       : _buildVehicleList(),
//                 ),
//                 if (_vehicles.isNotEmpty)
//                   Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: ElevatedButton(
//                       onPressed: _selectedVehicle != null ? _navigateToPublishRide : null,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.deepPurple,
//                         minimumSize: Size(double.infinity, 50),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: Text(
//                         'Continue',
//                         style: TextStyle(fontSize: 18, color: Colors.white),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _navigateToAddVehicle,
//         child: Icon(Icons.add),
//         backgroundColor: Colors.deepPurple,
//         tooltip: 'Add Vehicle',
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.directions_car_outlined, size: 64, color: Colors.grey),
//           SizedBox(height: 16),
//           Text(
//             'No vehicles found',
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 8),
//           Text(
//             'Add a vehicle to start publishing rides',
//             style: TextStyle(color: Colors.grey),
//           ),
//           SizedBox(height: 24),
//           ElevatedButton.icon(
//             onPressed: _navigateToAddVehicle,
//             icon: Icon(Icons.add),
//             label: Text('Add Vehicle'),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.deepPurple,
//               padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildVehicleList() {
//     return ListView.builder(
//       padding: EdgeInsets.all(16),
//       itemCount: _vehicles.length,
//       itemBuilder: (context, index) {
//         final vehicle = _vehicles[index];
//         final bool isSelected = _selectedVehicle == vehicle;

//         return Card(
//           elevation: isSelected ? 4 : 1,
//           margin: EdgeInsets.only(bottom: 12),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//             side: BorderSide(
//               color: isSelected ? Colors.deepPurple : Colors.transparent,
//               width: 2,
//             ),
//           ),
//           child: ListTile(
//             contentPadding: EdgeInsets.all(16),
//             leading: CircleAvatar(
//               backgroundColor: Colors.deepPurple.withOpacity(0.1),
//               child: Icon(
//                 Icons.directions_car,
//                 color: Colors.deepPurple,
//               ),
//             ),
//             title: Text(
//               vehicle['name'] ?? 'Unnamed Vehicle',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16,
//               ),
//             ),
//             subtitle: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: 4),
//                 Text('Model: ${vehicle['model'] ?? 'Unknown'}'),
//                 if (vehicle['registrationNumber'] != null)
//                   Text('Reg: ${vehicle['registrationNumber']}'),
//               ],
//             ),
//             trailing: Radio<Map<String, dynamic>>(
//               value: vehicle,
//               groupValue: _selectedVehicle,
//               activeColor: Colors.deepPurple,
//               onChanged: (value) {
//                 setState(() {
//                   _selectedVehicle = value;
//                 });
//               },
//             ),
//             onTap: () {
//               setState(() {
//                 _selectedVehicle = vehicle;
//               });
//             },
//           ),
//         );
//       },
//     );
//   }
// }

// //checking is it working,1 working but just showing unnamed vehicle
// import 'package:flutter/material.dart';
// import '../../../services/auth-service.dart';
// import '../Profile/AddCar/add_vehicle_screen.dart';
// import 'drop_screen.dart';
// import 'route_publishing_coordinator.dart';

// class PublishSelectVehicle extends StatefulWidget {
//   @override
//   _PublishSelectVehicleState createState() => _PublishSelectVehicleState();
// }

// class _PublishSelectVehicleState extends State<PublishSelectVehicle> {
//   final AuthService _authService = AuthService();
//   final RoutePublishingCoordinator _coordinator = RoutePublishingCoordinator();
//   List<Map<String, dynamic>> _vehicles = [];
//   Map<String, dynamic>? _selectedVehicle;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchVehicles();
//   }

//   Future<void> _fetchVehicles() async {
//     try {
//       final vehicles = await _authService.fetchUserCars();
//       setState(() {
//         _vehicles = vehicles ?? [];
//         _isLoading = false;

//         // Automatically select the first vehicle if one exists
//         if (_vehicles.isNotEmpty && _selectedVehicle == null) {
//           _selectedVehicle = _vehicles.first;
//         }
//       });
//     } catch (e) {
//       print('Error fetching vehicles: $e');
//       setState(() {
//         _isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to fetch vehicles. Please try again.')),
//       );
//     }
//   }

//   void _navigateToAddVehicle() async {
//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => AddVehicleScreen()),
//     );
//     if (result == true) {
//       // Refresh the vehicle list after adding a vehicle
//       _fetchVehicles();
//     }
//   }

//   void _navigateToPublishRide() {
//     if (_selectedVehicle != null) {
//       // Store the selected vehicle in the coordinator
//       _coordinator.updateVehicle(vehicle: _selectedVehicle!);

//       // Navigate to the location selection screen
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => PublishRideScreen(
//             selectedVehicle: _selectedVehicle!,
//           ),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Please select a vehicle to continue')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Select Vehicle'),
//         elevation: 0,
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: _isLoading
//           ? Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 Expanded(
//                   child: _vehicles.isEmpty
//                       ? _buildEmptyState()
//                       : _buildVehicleList(),
//                 ),
//                 if (_vehicles.isNotEmpty)
//                   Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: ElevatedButton(
//                       onPressed: _selectedVehicle != null
//                           ? _navigateToPublishRide
//                           : null,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.deepPurple,
//                         minimumSize: Size(double.infinity, 50),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: Text(
//                         'Continue',
//                         style: TextStyle(fontSize: 18, color: Colors.white),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _navigateToAddVehicle,
//         child: Icon(Icons.add),
//         backgroundColor: Colors.deepPurple,
//         tooltip: 'Add Vehicle',
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.directions_car_outlined, size: 64, color: Colors.grey),
//           SizedBox(height: 16),
//           Text(
//             'No vehicles found',
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 8),
//           Text(
//             'Add a vehicle to start publishing rides',
//             style: TextStyle(color: Colors.grey),
//           ),
//           SizedBox(height: 24),
//           ElevatedButton.icon(
//             onPressed: _navigateToAddVehicle,
//             icon: Icon(Icons.add),
//             label: Text('Add Vehicle'),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.deepPurple,
//               padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildVehicleList() {
//     return ListView.builder(
//       padding: EdgeInsets.all(16),
//       itemCount: _vehicles.length,
//       itemBuilder: (context, index) {
//         final vehicle = _vehicles[index];
//         final bool isSelected = _selectedVehicle == vehicle;

//         return Card(
//           elevation: isSelected ? 4 : 1,
//           margin: EdgeInsets.only(bottom: 12),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//             side: BorderSide(
//               color: isSelected ? Colors.deepPurple : Colors.transparent,
//               width: 2,
//             ),
//           ),
//           child: ListTile(
//             contentPadding: EdgeInsets.all(16),
//             leading: CircleAvatar(
//               backgroundColor: Colors.deepPurple.withOpacity(0.1),
//               child: Icon(
//                 Icons.directions_car,
//                 color: Colors.deepPurple,
//               ),
//             ),
//             title: Text(
//               vehicle['name'] ?? 'Unnamed Vehicle',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16,
//               ),
//             ),
//             subtitle: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: 4),
//                 Text('Model: ${vehicle['model'] ?? 'Unknown'}'),
//                 if (vehicle['registrationNumber'] != null)
//                   Text('Reg: ${vehicle['registrationNumber']}'),
//               ],
//             ),
//             trailing: Radio<Map<String, dynamic>>(
//               value: vehicle,
//               groupValue: _selectedVehicle,
//               activeColor: Colors.deepPurple,
//               onChanged: (value) {
//                 setState(() {
//                   _selectedVehicle = value;
//                 });
//               },
//             ),
//             onTap: () {
//               setState(() {
//                 _selectedVehicle = vehicle;
//               });
//             },
//           ),
//         );
//       },
//     );
//   }
// }

// //working fine but not showing vehicle details
// import 'package:flutter/material.dart';
// import '../../../services/auth-service.dart';
// import '../Profile/AddCar/add_vehicle_screen.dart';
// import 'drop_screen.dart';
// import 'route_publishing_coordinator.dart';

// class PublishSelectVehicle extends StatefulWidget {
//   @override
//   _PublishSelectVehicleState createState() => _PublishSelectVehicleState();
// }

// class _PublishSelectVehicleState extends State<PublishSelectVehicle> {
//   final AuthService _authService = AuthService();
//   final RoutePublishingCoordinator _coordinator = RoutePublishingCoordinator();
//   List<Map<String, dynamic>> _vehicles = [];
//   Map<String, dynamic>? _selectedVehicle;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     // Fetch vehicles when the screen is initialized
//     _fetchVehicles();
//   }

//   Future<void> _fetchVehicles() async {
//     try {
//       setState(() {
//         _isLoading = true; // Show loading indicator
//       });

//       // Fetch vehicles from the backend using AuthService
//       final vehicles = await _authService.fetchUserCars();
//       setState(() {
//         _vehicles = vehicles ?? [];
//         _isLoading = false;

//         // Auto-select the first vehicle if none is selected
//         if (_vehicles.isNotEmpty && _selectedVehicle == null) {
//           _selectedVehicle = _vehicles.first;
//         }
//       });
//     } catch (e) {
//       print('Error fetching vehicles: $e');
//       setState(() {
//         _isLoading = false; // Stop loading indicator on error
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to fetch vehicles. Please try again.')),
//       );
//     }
//   }

//   void _navigateToAddVehicle() async {
//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => AddVehicleScreen()),
//     );

//     if (result == true) {
//       // Refresh the list of vehicles after a new one is added
//       _fetchVehicles();
//     }
//   }

//   void _navigateToPublishRide() {
//     if (_selectedVehicle != null) {
//       // Pass the selected vehicle to the coordinator
//       _coordinator.updateVehicle(vehicle: _selectedVehicle!);

//       // Navigate to the next screen
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => PublishRideScreen(
//             selectedVehicle: _selectedVehicle!,
//           ),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Please select a vehicle to continue')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Select Vehicle'),
//         elevation: 0,
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: _isLoading
//           ? Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 Expanded(
//                   child: _vehicles.isEmpty
//                       ? _buildEmptyState()
//                       : _buildVehicleList(),
//                 ),
//                 if (_vehicles.isNotEmpty)
//                   Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: ElevatedButton(
//                       onPressed: _selectedVehicle != null
//                           ? _navigateToPublishRide
//                           : null,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.deepPurple,
//                         minimumSize: Size(double.infinity, 50),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: Text(
//                         'Continue',
//                         style: TextStyle(fontSize: 18, color: Colors.white),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _navigateToAddVehicle,
//         child: Icon(Icons.add),
//         backgroundColor: Colors.deepPurple,
//         tooltip: 'Add Vehicle',
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.directions_car_outlined, size: 64, color: Colors.grey),
//           SizedBox(height: 16),
//           Text(
//             'No vehicles found',
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 8),
//           Text(
//             'Add a vehicle to start publishing rides',
//             style: TextStyle(color: Colors.grey),
//           ),
//           SizedBox(height: 24),
//           ElevatedButton.icon(
//             onPressed: _navigateToAddVehicle,
//             icon: Icon(Icons.add),
//             label: Text('Add Vehicle'),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.deepPurple,
//               padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildVehicleList() {
//     return ListView.builder(
//       padding: EdgeInsets.all(16),
//       itemCount: _vehicles.length,
//       itemBuilder: (context, index) {
//         final vehicle = _vehicles[index];
//         final bool isSelected = _selectedVehicle == vehicle;

//         return Card(
//           elevation: isSelected ? 4 : 1,
//           margin: EdgeInsets.only(bottom: 12),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//             side: BorderSide(
//               color: isSelected ? Colors.deepPurple : Colors.transparent,
//               width: 2,
//             ),
//           ),
//           child: ListTile(
//             contentPadding: EdgeInsets.all(16),
//             leading: CircleAvatar(
//               backgroundColor: Colors.deepPurple.withOpacity(0.1),
//               child: Icon(
//                 Icons.directions_car,
//                 color: Colors.deepPurple,
//               ),
//             ),
//             title: Text(
//               vehicle['name'] ?? 'Unnamed Vehicle',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16,
//               ),
//             ),
//             subtitle: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: 4),
//                 Text('Model: ${vehicle['model'] ?? 'Unknown'}'),
//                 if (vehicle['registrationNumber'] != null)
//                   Text('Reg: ${vehicle['registrationNumber']}'),
//               ],
//             ),
//             trailing: Radio<Map<String, dynamic>>(
//               value: vehicle,
//               groupValue: _selectedVehicle,
//               activeColor: Colors.deepPurple,
//               onChanged: (value) {
//                 setState(() {
//                   _selectedVehicle = value;
//                 });
//               },
//             ),
//             onTap: () {
//               setState(() {
//                 _selectedVehicle = vehicle;
//               });
//             },
//           ),
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../services/auth-service.dart';
import '../Profile/AddCar/add_vehicle_screen.dart';
import 'drop_screen.dart';
import 'route_publishing_coordinator.dart';

class PublishSelectVehicle extends StatefulWidget {
  const PublishSelectVehicle({super.key});

  @override
  _PublishSelectVehicleState createState() => _PublishSelectVehicleState();
}

class _PublishSelectVehicleState extends State<PublishSelectVehicle> {
  final AuthService _authService = AuthService();
  final RoutePublishingCoordinator _coordinator = RoutePublishingCoordinator();
  List<Map<String, dynamic>> _vehicles = [];
  Map<String, dynamic>? _selectedVehicle;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchVehicles();
  }

  Future<void> _fetchVehicles() async {
    try {
      setState(() {
        _isLoading = true;
      });

      final vehicles = await _authService.fetchUserCars();
      setState(() {
        _vehicles = vehicles ?? [];
        _isLoading = false;

        if (_vehicles.isNotEmpty && _selectedVehicle == null) {
          _selectedVehicle = _vehicles.first;
        }
      });
    } catch (e) {
      print('Error fetching vehicles: $e');
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to fetch vehicles. Please try again.')),
      );
    }
  }

  void _navigateToAddVehicle() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddVehicleScreen()),
    );

    if (result == true) {
      _fetchVehicles();
    }
  }

  void _navigateToPublishRide() {
    if (_selectedVehicle != null) {
      _coordinator.updateCarVehicle(vehicle: _selectedVehicle!);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PublishRideScreen(
            selectedVehicle: _selectedVehicle!,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please select a vehicle to continue')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Vehicle'),
        elevation: 0,
        backgroundColor: Colors.yellow,
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: _vehicles.isEmpty
                      ? _buildEmptyState()
                      : _buildVehicleList(),
                ),
                if (_vehicles.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ElevatedButton(
                      onPressed: _selectedVehicle != null
                          ? _navigateToPublishRide
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow,
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Continue',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddVehicle,
        backgroundColor: Colors.yellow,
        tooltip: 'Add Vehicle',
        child: Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.directions_car_outlined, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'No vehicles found',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Add a vehicle to start publishing rides',
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _navigateToAddVehicle,
            icon: Icon(Icons.add),
            label: Text('Add Vehicle'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.yellow,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleList() {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: _vehicles.length,
      itemBuilder: (context, index) {
        final vehicle = _vehicles[index];
        final bool isSelected = _selectedVehicle == vehicle;

        // Extract values with proper default fallbacks
        final model = vehicle['vehicle_model'] ?? 'Unnamed Model';
        final registrationNumber =
            vehicle['registration_number'] ?? 'Not Provided';
        final seats = vehicle['num_seats']?.toString() ?? 'Not Specified';
        final features = vehicle['features'] is List
            ? (vehicle['features'] as List).join(", ")
            : vehicle['features'] ?? 'None';
        final type = vehicle['type'] ?? 'Unknown Type';

        return Card(
          elevation: isSelected ? 4 : 1,
          margin: EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: isSelected ? Colors.yellow : Colors.transparent,
              width: 2,
            ),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.all(16),
            leading: CircleAvatar(
              backgroundColor: Colors.yellow.withOpacity(0.1),
              child: Icon(
                Icons.directions_car,
                color: Colors.yellow,
              ),
            ),
            title: Text(
              model,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 4),
                Text('Model: $model'),
                Text('Type: $type'),
                Text('Reg: $registrationNumber'),
                Text('Seats: $seats'),
                Text(
                  'Features: $features',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
            trailing: Radio<Map<String, dynamic>>(
              value: vehicle,
              groupValue: _selectedVehicle,
              activeColor: Colors.yellowAccent,
              onChanged: (value) {
                setState(() {
                  _selectedVehicle = value;
                });
              },
            ),
            onTap: () {
              setState(() {
                _selectedVehicle = vehicle;
              });
            },
          ),
        );
      },
    );
  }
}
