import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';
import 'return_date_time.dart';
import 'route_publishing_coordinator.dart';

class ReturnRouteScreen extends StatefulWidget {
  const ReturnRouteScreen({super.key});

  @override
  _ReturnRouteScreenState createState() => _ReturnRouteScreenState();
}

class _ReturnRouteScreenState extends State<ReturnRouteScreen> {
  late LatLng sourceLocation;
  late LatLng destinationLocation;
  List<Map<String, dynamic>> routeOptions = [];
  List<LatLng> polylinePoints = [];
  int _selectedRoute = 0;
  final _coordinator = RoutePublishingCoordinator();

  @override
  void initState() {
    super.initState();
    // Get the original route data and reverse it
    final routeData = _coordinator.currentRouteData;
    sourceLocation = routeData['dropoff_location'] as LatLng;
    destinationLocation = routeData['pickup_location'] as LatLng;
    fetchRouteDetails();
  }

  /// Fetch dynamic routes using OSRM API
  Future<void> fetchRouteDetails() async {
    final coordinates = [
      '${sourceLocation.longitude},${sourceLocation.latitude}',
      '${destinationLocation.longitude},${destinationLocation.latitude}'
    ].join(';');

    try {
      final response = await Dio().get(
        'https://router.project-osrm.org/route/v1/driving/$coordinates',
        queryParameters: {
          'overview': 'full',
          'alternatives': true,
          'geometries': 'geojson',
        },
      );

      final routes = response.data['routes'] as List;
      setState(() {
        routeOptions = routes.asMap().entries.map((entry) {
          final route = entry.value;
          final hasToll = entry.key % 2 == 0;
          final routeCoordinates = route['geometry']['coordinates'];
          final distance = route['distance'] / 1000; // Convert to kilometers
          
          // Update the return route data in coordinator
          _coordinator.updateReturnLocationData(
            pickupLocation: sourceLocation,
            pickupDescription: _coordinator.currentRouteData['dropoff_name'],
            dropoffLocation: destinationLocation,
            dropoffDescription: _coordinator.currentRouteData['pickup_name'],
            intermediateStops: [], // Reset intermediate stops for return journey
            distance: distance,
          );

          return {
            'duration': '${(route['duration'] / 60).toStringAsFixed(0)} min',
            'description': '${distance.toStringAsFixed(2)} km',
            'hasToll': hasToll,
            'routePoints': routeCoordinates
                .map<LatLng>((coord) => LatLng(coord[1], coord[0]))
                .toList(),
          };
        }).toList();

        // Set default route
        if (routeOptions.isNotEmpty) {
          _selectedRoute = 0;
          polylinePoints = routeOptions[0]['routePoints'];
        }
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to fetch routes.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Return Route'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Map Section
          Expanded(
            child: FlutterMap(
              options: MapOptions(
                initialCenter: sourceLocation,
                initialZoom: 10.0,
              ),
              children: [
                TileLayer(
                  urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: sourceLocation,
                      child: const Icon(Icons.location_pin, color: Colors.green, size: 40),
                    ),
                    Marker(
                      point: destinationLocation,
                      child: const Icon(Icons.location_pin, color: Colors.red, size: 40),
                    ),
                  ],
                ),
                if (polylinePoints.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: polylinePoints,
                        color: Colors.blue,
                        strokeWidth: 4.0,
                      ),
                    ],
                  ),
              ],
            ),
          ),
          // Options Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Choose your return route',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16.0),
                if (routeOptions.isNotEmpty)
                  Column(
                    children: routeOptions.asMap().entries.map((entry) {
                      final index = entry.key;
                      final route = entry.value;
                      return RadioListTile<int>(
                        value: index,
                        groupValue: _selectedRoute,
                        onChanged: (value) {
                          setState(() {
                            _selectedRoute = value!;
                            polylinePoints = routeOptions[_selectedRoute]['routePoints'];
                          });
                        },
                        title: Text(
                          '${route['duration']} - ${route['description']}',
                        ),
                        subtitle: Text(route['hasToll'] ? 'Includes tolls' : 'No tolls'),
                      );
                    }).toList(),
                  ),
              ],
            ),
          ),
          // Confirm Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: ElevatedButton(
              onPressed: () {
                _coordinator.updateReturnPrice(
                  amount: _coordinator.currentRouteData['price'],
                  currency: _coordinator.currentRouteData['currency'] ?? 'INR'
                );

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DateTimePickerScreen(),
                  ),
                );
              },
              child: const Text("Confirm Return Route"),
            ),
          ),
        ],
      ),
    );
  }
}

/*
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';
import 'location_picker_screen.dart';
import 'return_date_time.dart';
import 'route_publishing_coordinator.dart';

class ReturnRouteScreen extends StatefulWidget {
  const ReturnRouteScreen({super.key});

  @override
  _ReturnRouteScreenState createState() => _ReturnRouteScreenState();
}

class _ReturnRouteScreenState extends State<ReturnRouteScreen> {
  LatLng sourceLocation = LatLng(19.0760, 72.8777); // Default: Mumbai
  LatLng? destinationLocation;
  List<Map<String, dynamic>> routeOptions = [];
  List<LatLng> polylinePoints = [];
  int _selectedRoute = 0;
  final _coordinator = RoutePublishingCoordinator();

  /// Fetch dynamic routes using OSRM API
  Future<void> fetchRouteDetails() async {
    if (destinationLocation == null) return;

    final coordinates = [
      '${sourceLocation.longitude},${sourceLocation.latitude}',
      '${destinationLocation!.longitude},${destinationLocation!.latitude}'
    ].join(';');

    try {
      final response = await Dio().get(
        'https://router.project-osrm.org/route/v1/driving/$coordinates',
        queryParameters: {
          'overview': 'full',
          'alternatives': true,
          'geometries': 'geojson',
        },
      );

      final routes = response.data['routes'] as List;
      setState(() {
        routeOptions = routes.asMap().entries.map((entry) {
          final route = entry.value;
          final hasToll =
              entry.key % 2 == 0; // Example: Alternate routes have tolls
          final routeCoordinates = route['geometry']['coordinates'];
          return {
            'duration': '${(route['duration'] / 60).toStringAsFixed(0)} min',
            'description':
                '${(route['distance'] / 1000).toStringAsFixed(2)} km',
            'hasToll': hasToll,
            'routePoints': routeCoordinates
                .map<LatLng>((coord) => LatLng(coord[1], coord[0]))
                .toList(),
          };
        }).toList();

        // Set default route
        if (routeOptions.isNotEmpty) {
          _selectedRoute = 0;
          polylinePoints = routeOptions[0]['routePoints'];
        }
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to fetch routes.")),
      );
    }
  }

  /// Pick a location (source or destination)
  void pickLocation(bool isSource) async {
    final location = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LocationPickerScreen(
          title:
              isSource ? "Pick Source Location" : "Pick Destination Location",
          onLocationSelected: (LatLng loc) {
            setState(() {
              if (isSource) {
                sourceLocation = loc;
              } else {
                destinationLocation = loc;
              }
            });
          },
        ),
      ),
    );

    if (destinationLocation != null) {
      fetchRouteDetails();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Return Route'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Map Section
          Expanded(
            child: FlutterMap(
              options: MapOptions(
                initialCenter: sourceLocation,
                initialZoom: 10.0,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: sourceLocation,
                      child: const Icon(Icons.location_pin,
                          color: Colors.green, size: 40),
                    ),
                    if (destinationLocation != null)
                      Marker(
                        point: destinationLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.red, size: 40),
                      ),
                  ],
                ),
                if (polylinePoints.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: polylinePoints,
                        color: Colors.blue,
                        strokeWidth: 4.0,
                      ),
                    ],
                  ),
              ],
            ),
          ),
          // Options Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'What is your return route?',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16.0),
                if (routeOptions.isNotEmpty)
                  Column(
                    children: routeOptions.asMap().entries.map((entry) {
                      final index = entry.key;
                      final route = entry.value;
                      return RadioListTile<int>(
                        value: index,
                        groupValue: _selectedRoute,
                        onChanged: (value) {
                          setState(() {
                            _selectedRoute = value!;
                            polylinePoints =
                                routeOptions[_selectedRoute]['routePoints'];
                          });
                        },
                        title: Text(
                          '${route['duration']} - ${route['description']}',
                        ),
                        subtitle: Text(
                            route['hasToll'] ? 'Includes tolls' : 'No tolls'),
                      );
                    }).toList(),
                  ),
              ],
            ),
          ),
          // Pick Destination and Confirm Button
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Column(
              children: [
                ElevatedButton(
                  onPressed: () => pickLocation(true),
                  child: const Text("Pick Source Location"),
                ),
                ElevatedButton(
                  onPressed: () => pickLocation(false),
                  child: const Text("Pick Destination Location"),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (destinationLocation == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content:
                                Text("Please pick a destination location.")),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DateTimePickerScreen(),
                        ),
                      );
                    }
                  },
                  child: const Text("Confirm Route"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ReturnRouteScreen(),
  ));
}
*/