/*
// Add dependencies in pubspec.yaml:
// flutter_map: ^4.0.0
// latlong2: ^0.8.1
// dio: ^5.0.3 (for fetching search suggestions)

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';

class LocationPickerScreen extends StatefulWidget {
  @override
  _LocationPickerScreenState createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  LatLng? selectedLocation;
  TextEditingController searchController = TextEditingController();
  List<dynamic> searchResults = [];
  MapController mapController = MapController();

  // Function to fetch location suggestions
  Future<void> fetchLocationSuggestions(String query) async {
    if (query.isEmpty) return;

    final response = await Dio().get(
      'https://nominatim.openstreetmap.org/search',
      queryParameters: {
        'q': query,
        'format': 'json',
        'addressdetails': 1,
      },
    );

    setState(() {
      searchResults = response.data;
    });
  }

  void onMapTap(LatLng latLng) {
    setState(() {
      selectedLocation = latLng;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pick a Location'),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: 'Search for a location',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (query) {
                fetchLocationSuggestions(query);
              },
            ),
          ),

          // Search Results
          if (searchResults.isNotEmpty)
            Expanded(
              child: ListView.builder(
                itemCount: searchResults.length,
                itemBuilder: (context, index) {
                  final result = searchResults[index];
                  return ListTile(
                    title: Text(result['display_name'] ?? ''),
                    onTap: () {
                      final lat = double.parse(result['lat']);
                      final lon = double.parse(result['lon']);

                      setState(() {
                        selectedLocation = LatLng(lat, lon);
                        searchResults = [];
                        mapController.move(selectedLocation!, 15.0);
                      });
                    },
                  );
                },
              ),
            ),

          // Map
          Expanded(
            child: FlutterMap(
              mapController: mapController,
              options: MapOptions(
                center: selectedLocation ??
                    LatLng(19.0760, 72.8777), // Default to Mumbai
                zoom: 13.0,
                onTap: (tapPosition, point) => onMapTap(point),
              ),
              layers: [
                TileLayerOptions(
                  urlTemplate:
                      'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  subdomains: ['a', 'b', 'c'],
                ),
                if (selectedLocation != null)
                  MarkerLayerOptions(
                    markers: [
                      Marker(
                        width: 50.0,
                        height: 50.0,
                        point: selectedLocation!,
                        builder: (ctx) => Icon(
                          Icons.location_pin,
                          color: Colors.red,
                          size: 40.0,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),

          // Confirm Button
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {
                if (selectedLocation != null) {
                  Navigator.pop(context, selectedLocation);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Please select a location.')),
                  );
                }
              },
              child: Text('Confirm Location'),
            ),
          ),
        ],
      ),
    );
  }
}
*/

// correct code for drop
/*

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';

class LocationPickerScreen extends StatefulWidget {
  final Key? key;

  const LocationPickerScreen({this.key}) : super(key: key);

  @override
  _LocationPickerScreenState createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  LatLng? selectedLocation;
  TextEditingController searchController = TextEditingController();
  List<dynamic> searchResults = [];
  final MapController mapController = MapController();

  // Function to fetch location suggestions
  Future<void> fetchLocationSuggestions(String query) async {
    if (query.isEmpty) return;

    try {
      final response = await Dio().get(
        'https://nominatim.openstreetmap.org/search',
        queryParameters: {
          'q': query,
          'format': 'json',
          'addressdetails': 1,
        },
      );

      setState(() {
        searchResults = response.data;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to fetch suggestions.')),
      );
    }
  }

  void onMapTap(LatLng latLng) {
    setState(() {
      selectedLocation = latLng;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
            'Where Would you like to Drop Off the Passengers,Pick a Location'),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: const InputDecoration(
                labelText: 'Search for a location',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (query) {
                fetchLocationSuggestions(query);
              },
            ),
          ),

          // Search Results
          if (searchResults.isNotEmpty)
            Expanded(
              child: ListView.builder(
                itemCount: searchResults.length,
                itemBuilder: (context, index) {
                  final result = searchResults[index];
                  return ListTile(
                    title: Text(result['display_name'] ?? ''),
                    onTap: () {
                      final lat = double.parse(result['lat']);
                      final lon = double.parse(result['lon']);

                      setState(() {
                        selectedLocation = LatLng(lat, lon);
                        searchResults = [];
                        mapController.move(selectedLocation!, 15.0);
                      });
                    },
                  );
                },
              ),
            ),

          // Map
          Expanded(
            child: FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter: selectedLocation ??
                    LatLng(19.0760, 72.8777), // Default to Mumbai
                initialZoom: 13.0,
                onTap: (tapPosition, point) => onMapTap(point),
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  subdomains: ['a', 'b', 'c'],
                ),
                if (selectedLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: selectedLocation!,
                        width: 50.0,
                        height: 50.0,
                        child: const Icon(
                          Icons.location_pin,
                          color: Colors.red,
                          size: 40.0,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),

          // Confirm Button
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {
                if (selectedLocation != null) {
                  Navigator.pop(context, selectedLocation);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please select a location.')),
                  );
                }
              },
              child: const Text('Confirm Location'),
            ),
          ),
        ],
      ),
    );
  }
}
*/

//combine code of both with what is your route but with main.dart
/*
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Carpool Ride',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: PickDropFlow(),
    );
  }
}

class PickDropFlow extends StatefulWidget {
  @override
  _PickDropFlowState createState() => _PickDropFlowState();
}

class _PickDropFlowState extends State<PickDropFlow> {
  LatLng? pickUpLocation;
  LatLng? dropOffLocation;
  bool isPickUpSelected = false;

  // Fetch route time and distance
  Future<Map<String, dynamic>> fetchRouteDetails(
      LatLng start, LatLng end) async {
    try {
      final response = await Dio().get(
        'https://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}',
        queryParameters: {'overview': 'false'},
      );

      final data = response.data['routes'][0];
      return {
        'distance': (data['distance'] / 1000).toStringAsFixed(2), // in km
        'duration': (data['duration'] / 3600).toStringAsFixed(2) // in hours
      };
    } catch (e) {
      print('Error fetching route details: $e');
      return {'distance': 'N/A', 'duration': 'N/A'};
    }
  }

  Future<LatLng?> selectLocation(String title) async {
    return await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LocationPickerScreen(title: title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Publish Your Ride")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            title: const Text("Pick-Up Location"),
            subtitle: Text(
              pickUpLocation != null
                  ? "${pickUpLocation!.latitude}, ${pickUpLocation!.longitude}"
                  : "Select Pick-Up Location",
            ),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () async {
              final location = await selectLocation("Pick-Up Location");
              if (location != null) {
                setState(() {
                  pickUpLocation = location;
                });
              }
            },
          ),
          ListTile(
            title: const Text("Drop-Off Location"),
            subtitle: Text(
              dropOffLocation != null
                  ? "${dropOffLocation!.latitude}, ${dropOffLocation!.longitude}"
                  : "Select Drop-Off Location",
            ),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () async {
              final location = await selectLocation("Drop-Off Location");
              if (location != null) {
                setState(() {
                  dropOffLocation = location;
                });
              }
            },
          ),
          if (pickUpLocation != null && dropOffLocation != null)
            FutureBuilder(
              future: fetchRouteDetails(pickUpLocation!, dropOffLocation!),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final route = snapshot.data as Map<String, dynamic>;
                return Card(
                  margin: const EdgeInsets.all(16.0),
                  child: ListTile(
                    title: const Text("Route Details"),
                    subtitle: Text(
                      "Distance: ${route['distance']} km\nDuration: ${route['duration']} hrs",
                    ),
                    trailing: const Icon(Icons.directions_car),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class LocationPickerScreen extends StatefulWidget {
  final String title;

  LocationPickerScreen({required this.title});

  @override
  _LocationPickerScreenState createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  LatLng? selectedLocation;
  TextEditingController searchController = TextEditingController();
  List<dynamic> searchResults = [];
  final MapController mapController = MapController();

  Future<void> fetchLocationSuggestions(String query) async {
    if (query.isEmpty) return;

    try {
      final response = await Dio().get(
        'https://nominatim.openstreetmap.org/search',
        queryParameters: {'q': query, 'format': 'json'},
      );

      setState(() {
        searchResults = response.data;
      });
    } catch (e) {
      print('Failed to fetch suggestions: $e');
    }
  }

  void onMapTap(LatLng latLng) {
    setState(() {
      selectedLocation = latLng;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: const InputDecoration(
                labelText: "Search Location",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (query) => fetchLocationSuggestions(query),
            ),
          ),
          if (searchResults.isNotEmpty)
            Expanded(
              child: ListView.builder(
                itemCount: searchResults.length,
                itemBuilder: (context, index) {
                  final result = searchResults[index];
                  return ListTile(
                    title: Text(result['display_name']),
                    onTap: () {
                      final lat = double.parse(result['lat']);
                      final lon = double.parse(result['lon']);
                      setState(() {
                        selectedLocation = LatLng(lat, lon);
                        searchResults.clear();
                        mapController.move(selectedLocation!, 15);
                      });
                    },
                  );
                },
              ),
            ),
          Expanded(
            child: FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter: selectedLocation ?? LatLng(19.0760, 72.8777),
                initialZoom: 13.0,
                onTap: (tapPosition, point) => onMapTap(point),
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                if (selectedLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: selectedLocation!,
                        width: 40,
                        height: 40,
                        child: const Icon(Icons.location_pin,
                            color: Colors.red, size: 40),
                      )
                    ],
                  ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (selectedLocation != null) {
                Navigator.pop(context, selectedLocation);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please select a location")),
                );
              }
            },
            child: const Text("Confirm Location"),
          )
        ],
      ),
    );
  }
}
*/
// just ui no working
/*
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:dio/dio.dart';
import 'package:latlong2/latlong.dart';

class PublishRideScreen extends StatefulWidget {
  const PublishRideScreen({super.key});

  @override
  State<PublishRideScreen> createState() => _PublishRideScreenState();
}

class _PublishRideScreenState extends State<PublishRideScreen> {
  LatLng? pickUpLocation;
  LatLng? dropOffLocation;
  List<LatLng> routePoints = [];
  String distance = '';
  String duration = '';

  final MapController _mapController = MapController();

  // Fetch route details using OSRM API
  Future<void> fetchRouteDetails() async {
    if (pickUpLocation == null || dropOffLocation == null) return;

    try {
      final response = await Dio().get(
        'https://router.project-osrm.org/route/v1/driving/${pickUpLocation!.longitude},${pickUpLocation!.latitude};${dropOffLocation!.longitude},${dropOffLocation!.latitude}',
        queryParameters: {'overview': 'simplified', 'geometries': 'geojson'},
      );

      final route = response.data['routes'][0];
      final geometry = route['geometry']['coordinates'];

      setState(() {
        routePoints = geometry.map<LatLng>((coord) {
          return LatLng(coord[1], coord[0]);
        }).toList();

        distance = (route['distance'] / 1000).toStringAsFixed(2); // km
        duration = (route['duration'] / 60).toStringAsFixed(0); // mins
      });
    } catch (e) {
      print('Error fetching route: $e');
    }
  }

  // Select location via picker
  Future<LatLng?> selectLocation(String title) async {
    return await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LocationPickerScreen(title: title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Publish Your Ride")),
      body: Column(
        children: [
          ListTile(
            title: const Text("Pick-Up Location"),
            subtitle: Text(
              pickUpLocation != null
                  ? "${pickUpLocation!.latitude}, ${pickUpLocation!.longitude}"
                  : "Select Pick-Up Location",
            ),
            trailing: const Icon(Icons.location_on, color: Colors.green),
            onTap: () async {
              final location = await selectLocation("Pick-Up Location");
              if (location != null) {
                setState(() {
                  pickUpLocation = location;
                });
                fetchRouteDetails();
              }
            },
          ),
          ListTile(
            title: const Text("Drop-Off Location"),
            subtitle: Text(
              dropOffLocation != null
                  ? "${dropOffLocation!.latitude}, ${dropOffLocation!.longitude}"
                  : "Select Drop-Off Location",
            ),
            trailing: const Icon(Icons.location_on, color: Colors.red),
            onTap: () async {
              final location = await selectLocation("Drop-Off Location");
              if (location != null) {
                setState(() {
                  dropOffLocation = location;
                });
                fetchRouteDetails();
              }
            },
          ),
          if (pickUpLocation != null && dropOffLocation != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Distance: $distance km | Duration: $duration mins",
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
                initialZoom: 10.0,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                if (pickUpLocation != null)
                  MarkerLayer(markers: [
                    Marker(
                      point: pickUpLocation!,
                      child: const Icon(Icons.location_pin,
                          color: Colors.green, size: 40),
                    ),
                  ]),
                if (dropOffLocation != null)
                  MarkerLayer(markers: [
                    Marker(
                      point: dropOffLocation!,
                      child: const Icon(Icons.location_pin,
                          color: Colors.red, size: 40),
                    ),
                  ]),
                if (routePoints.isNotEmpty)
                  PolylineLayer(polylines: [
                    Polyline(
                      points: routePoints,
                      color: Colors.blue,
                      strokeWidth: 4.0,
                    ),
                  ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LocationPickerScreen extends StatelessWidget {
  final String title;

  const LocationPickerScreen({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text("Add location picker logic here")),
    );
  }
}
*/

//working code but the search functionality is not working
/*
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';

class PublishRideScreen extends StatefulWidget {
  const PublishRideScreen({super.key});

  @override
  State<PublishRideScreen> createState() => _PublishRideScreenState();
}

class _PublishRideScreenState extends State<PublishRideScreen> {
  LatLng? pickUpLocation; // Pick-up location
  LatLng? dropOffLocation; // Drop-off location
  List<LatLng> stopPoints = []; // Stops in the journey
  List<LatLng> routePoints = []; // Polyline points
  String distance = '';
  String duration = '';

  final MapController _mapController = MapController();

  // Fetch route details using OSRM API
  Future<void> fetchRouteDetails() async {
    if (pickUpLocation == null || dropOffLocation == null) return;

    String coordinates =
        '${pickUpLocation!.longitude},${pickUpLocation!.latitude};${dropOffLocation!.longitude},${dropOffLocation!.latitude}';

    for (var stop in stopPoints) {
      coordinates += ';${stop.longitude},${stop.latitude}';
    }

    try {
      final response = await Dio().get(
        'https://router.project-osrm.org/route/v1/driving/$coordinates',
        queryParameters: {'overview': 'simplified', 'geometries': 'geojson'},
      );

      final route = response.data['routes'][0];
      final geometry = route['geometry']['coordinates'];

      setState(() {
        routePoints = geometry.map<LatLng>((coord) {
          return LatLng(coord[1], coord[0]);
        }).toList();

        distance = (route['distance'] / 1000).toStringAsFixed(2);
        duration = (route['duration'] / 60).toStringAsFixed(0);
      });
    } catch (e) {
      print('Error fetching route: $e');
    }
  }

  // Select a location using a map picker
  Future<LatLng?> selectLocation(BuildContext context, String title) async {
    LatLng? selectedLocation;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LocationPickerScreen(
          title: title,
          onLocationSelected: (location) {
            selectedLocation = location;
          },
        ),
      ),
    );

    return selectedLocation;
  }

  void addStop() async {
    final stop = await selectLocation(context, "Add Stop Location");
    if (stop != null) {
      setState(() {
        stopPoints.add(stop);
      });
      fetchRouteDetails();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Publish Your Ride")),
      body: Column(
        children: [
          // Pick-Up Location
          ListTile(
            title: const Text("Pick-Up Location"),
            subtitle: Text(
              pickUpLocation != null
                  ? "${pickUpLocation!.latitude}, ${pickUpLocation!.longitude}"
                  : "Select Pick-Up Location",
            ),
            onTap: () async {
              final location =
                  await selectLocation(context, "Pick-Up Location");
              if (location != null) {
                setState(() {
                  pickUpLocation = location;
                });
                fetchRouteDetails();
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.green),
          ),

          // Drop-Off Location
          ListTile(
            title: const Text("Drop-Off Location"),
            subtitle: Text(
              dropOffLocation != null
                  ? "${dropOffLocation!.latitude}, ${dropOffLocation!.longitude}"
                  : "Select Drop-Off Location",
            ),
            onTap: () async {
              final location =
                  await selectLocation(context, "Drop-Off Location");
              if (location != null) {
                setState(() {
                  dropOffLocation = location;
                });
                fetchRouteDetails();
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.red),
          ),

          // Stops
          ListTile(
            title: const Text("Add Stops"),
            onTap: addStop,
            trailing: const Icon(Icons.add_location_alt),
          ),

          // Route Details
          if (pickUpLocation != null && dropOffLocation != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Distance: $distance km | Duration: $duration mins",
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

          // Map with route and stops
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
                initialZoom: 10.0,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                if (pickUpLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: pickUpLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.green, size: 40),
                      ),
                    ],
                  ),
                if (dropOffLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: dropOffLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.red, size: 40),
                      ),
                    ],
                  ),
                if (stopPoints.isNotEmpty)
                  MarkerLayer(
                    markers: stopPoints.map((stop) {
                      return Marker(
                        point: stop,
                        child: const Icon(Icons.location_pin,
                            color: Colors.blue, size: 30),
                      );
                    }).toList(),
                  ),
                if (routePoints.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: routePoints,
                        color: Colors.blue,
                        strokeWidth: 4.0,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LocationPickerScreen extends StatefulWidget {
  final String title;
  final Function(LatLng) onLocationSelected;

  const LocationPickerScreen({
    required this.title,
    required this.onLocationSelected,
    super.key,
  });

  @override
  State<LocationPickerScreen> createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  LatLng? selectedLocation;
  final MapController mapController = MapController();

  void onMapTap(LatLng latLng) {
    setState(() {
      selectedLocation = latLng;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          Expanded(
            child: FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter: LatLng(19.0760, 72.8777),
                initialZoom: 10.0,
                onTap: (_, point) => onMapTap(point),
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                if (selectedLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: selectedLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.red, size: 40),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (selectedLocation != null) {
                widget.onLocationSelected(selectedLocation!);
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please select a location')),
                );
              }
            },
            child: const Text("Confirm Location"),
          ),
        ],
      ),
    );
  }
}
*/

// working code but incorrect algorithm of pick drop and stop
/*
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';

class PublishRideScreen extends StatefulWidget {
  const PublishRideScreen({super.key});

  @override
  State<PublishRideScreen> createState() => _PublishRideScreenState();
}

class _PublishRideScreenState extends State<PublishRideScreen> {
  LatLng? pickUpLocation; // Pick-up location
  LatLng? dropOffLocation; // Drop-off location
  List<LatLng> stopPoints = []; // Stops in the journey
  List<LatLng> routePoints = []; // Polyline points
  String distance = '';
  String duration = '';

  final MapController _mapController = MapController();

  Future<void> fetchRouteDetails() async {
    if (pickUpLocation == null || dropOffLocation == null) return;

    String coordinates =
        '${pickUpLocation!.longitude},${pickUpLocation!.latitude};${dropOffLocation!.longitude},${dropOffLocation!.latitude}';
    try {
      final response = await Dio().get(
        'https://router.project-osrm.org/route/v1/driving/$coordinates',
        queryParameters: {'overview': 'simplified', 'geometries': 'geojson'},
      );

      final route = response.data['routes'][0];
      final geometry = route['geometry']['coordinates'];

      setState(() {
        routePoints = geometry.map<LatLng>((coord) {
          return LatLng(coord[1], coord[0]);
        }).toList();

        distance = (route['distance'] / 1000).toStringAsFixed(2);
        duration = (route['duration'] / 60).toStringAsFixed(0);
      });
    } catch (e) {
      print('Error fetching route: $e');
    }
  }

  Future<LatLng?> selectLocation(BuildContext context, String title) async {
    LatLng? selectedLocation;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LocationPickerScreen(
          title: title,
          onLocationSelected: (location) {
            selectedLocation = location;
          },
        ),
      ),
    );

    return selectedLocation;
  }

  void addStop() async {
    final stop = await selectLocation(context, "Add Stop Location");
    if (stop != null) {
      setState(() {
        stopPoints.add(stop);
      });
      fetchRouteDetails();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Publish Your Ride")),
      body: Column(
        children: [
          ListTile(
            title: const Text("Pick-Up Location"),
            subtitle: Text(
              pickUpLocation != null
                  ? "${pickUpLocation!.latitude}, ${pickUpLocation!.longitude}"
                  : "Select Pick-Up Location",
            ),
            onTap: () async {
              final location =
                  await selectLocation(context, "Pick-Up Location");
              if (location != null) {
                setState(() {
                  pickUpLocation = location;
                });
                fetchRouteDetails();
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.green),
          ),
          ListTile(
            title: const Text("Drop-Off Location"),
            subtitle: Text(
              dropOffLocation != null
                  ? "${dropOffLocation!.latitude}, ${dropOffLocation!.longitude}"
                  : "Select Drop-Off Location",
            ),
            onTap: () async {
              final location =
                  await selectLocation(context, "Drop-Off Location");
              if (location != null) {
                setState(() {
                  dropOffLocation = location;
                });
                fetchRouteDetails();
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.red),
          ),
          ListTile(
            title: const Text("Add Stops"),
            onTap: addStop,
            trailing: const Icon(Icons.add_location_alt),
          ),
          if (pickUpLocation != null && dropOffLocation != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Distance: $distance km | Duration: $duration mins",
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
                initialZoom: 10.0,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                if (pickUpLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: pickUpLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.green, size: 40),
                      ),
                    ],
                  ),
                if (dropOffLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: dropOffLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.red, size: 40),
                      ),
                    ],
                  ),
                if (routePoints.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: routePoints,
                        color: Colors.blue,
                        strokeWidth: 4.0,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LocationPickerScreen extends StatefulWidget {
  final String title;
  final Function(LatLng) onLocationSelected;

  const LocationPickerScreen({
    required this.title,
    required this.onLocationSelected,
    super.key,
  });

  @override
  State<LocationPickerScreen> createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  LatLng? selectedLocation;
  final MapController mapController = MapController();
  final TextEditingController searchController = TextEditingController();
  List<dynamic> searchResults = [];

  Future<void> fetchLocationSuggestions(String query) async {
    if (query.isEmpty) return;

    try {
      final response = await Dio().get(
        'https://nominatim.openstreetmap.org/search',
        queryParameters: {'q': query, 'format': 'json'},
      );

      setState(() {
        searchResults = response.data;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to fetch suggestions.")),
      );
    }
  }

  void onMapTap(LatLng point) {
    setState(() {
      selectedLocation = point;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: const InputDecoration(
                labelText: "Search for a location",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                fetchLocationSuggestions(value);
              },
            ),
          ),
          if (searchResults.isNotEmpty)
            Expanded(
              child: ListView.builder(
                itemCount: searchResults.length,
                itemBuilder: (context, index) {
                  final result = searchResults[index];
                  return ListTile(
                    title: Text(result['display_name']),
                    onTap: () {
                      final lat = double.parse(result['lat']);
                      final lon = double.parse(result['lon']);

                      setState(() {
                        selectedLocation = LatLng(lat, lon);
                        searchResults = [];
                        mapController.move(selectedLocation!, 15.0);
                      });
                    },
                  );
                },
              ),
            ),
          Expanded(
            child: FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter: LatLng(19.0760, 72.8777),
                initialZoom: 10.0,
                onTap: (_, point) => onMapTap(point),
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                if (selectedLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: selectedLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.red, size: 40),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (selectedLocation != null) {
                widget.onLocationSelected(selectedLocation!);
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please select a location.")),
                );
              }
            },
            child: const Text("Confirm Location"),
          ),
        ],
      ),
    );
  }
}
*/

/*
//next button added code working
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:image_picker/image_picker.dart'; // Image picker
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';
import 'location_picker_screen.dart';
import 'confirm_stops_screen.dart';

class PublishRideScreen extends StatefulWidget {
  const PublishRideScreen({super.key});

  @override
  State<PublishRideScreen> createState() => _PublishRideScreenState();
}

class _PublishRideScreenState extends State<PublishRideScreen> {
  LatLng? pickUpLocation;
  LatLng? dropOffLocation;
  List<LatLng> stopPoints = [];
  List<LatLng> routePoints = [];
  String distance = '';
  String duration = '';

  final MapController _mapController = MapController();

  // Image Picker variables
  final ImagePicker _picker = ImagePicker();
  File? _imageFile;

  Future<void> fetchRouteDetails() async {
    if (pickUpLocation == null || dropOffLocation == null) return;

    String coordinates =
        '${pickUpLocation!.longitude},${pickUpLocation!.latitude};${dropOffLocation!.longitude},${dropOffLocation!.latitude}';
    try {
      final response = await Dio().get(
        'https://router.project-osrm.org/route/v1/driving/$coordinates',
        queryParameters: {'overview': 'simplified', 'geometries': 'geojson'},
      );

      final route = response.data['routes'][0];
      final geometry = route['geometry']['coordinates'];

      setState(() {
        routePoints = geometry.map<LatLng>((coord) {
          return LatLng(coord[1], coord[0]);
        }).toList();

        distance = (route['distance'] / 1000).toStringAsFixed(2);
        duration = (route['duration'] / 60).toStringAsFixed(0);
      });
    } catch (e) {
      print('Error fetching route: $e');
    }
  }

  Future<LatLng?> selectLocation(BuildContext context, String title) async {
    LatLng? selectedLocation;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LocationPickerScreen(
          title: title,
          onLocationSelected: (location) {
            selectedLocation = location;
          },
        ),
      ),
    );

    return selectedLocation;
  }

  void addStop() async {
    final stop = await selectLocation(context, "Add Stop Location");
    if (stop != null) {
      setState(() {
        stopPoints.add(stop);
      });
      fetchRouteDetails();
    }
  }

  Future<void> pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(
          source: ImageSource.gallery, imageQuality: 80); // Image quality
      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
        });
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  void goToConfirmStopsScreen() {
    if (pickUpLocation != null && dropOffLocation != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ConfirmStopsScreen(
            pickUpLocation: pickUpLocation!,
            dropOffLocation: dropOffLocation!,
            stopPoints: stopPoints,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content:
                Text("Please select both Pick-Up and Drop-Off locations.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Publish Your Ride")),
      body: Column(
        children: [
          ListTile(
            title: const Text("Pick-Up Location"),
            subtitle: Text(
              pickUpLocation != null
                  ? "${pickUpLocation!.latitude}, ${pickUpLocation!.longitude}"
                  : "Select Pick-Up Location",
            ),
            onTap: () async {
              final location =
                  await selectLocation(context, "Pick-Up Location");
              if (location != null) {
                setState(() {
                  pickUpLocation = location;
                });
                fetchRouteDetails();
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.green),
          ),
          ListTile(
            title: const Text("Drop-Off Location"),
            subtitle: Text(
              dropOffLocation != null
                  ? "${dropOffLocation!.latitude}, ${dropOffLocation!.longitude}"
                  : "Select Drop-Off Location",
            ),
            onTap: () async {
              final location =
                  await selectLocation(context, "Drop-Off Location");
              if (location != null) {
                setState(() {
                  dropOffLocation = location;
                });
                fetchRouteDetails();
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.red),
          ),
          ListTile(
            title: const Text("Add Stops"),
            onTap: addStop,
            trailing: const Icon(Icons.add_location_alt),
          ),
          ListTile(
            title: const Text("Select Ride Image"),
            onTap: pickImage,
            trailing: const Icon(Icons.photo_library),
          ),
          if (_imageFile != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.file(_imageFile!, height: 150, width: 150),
            ),
          if (pickUpLocation != null && dropOffLocation != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Distance: $distance km | Duration: $duration mins",
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ElevatedButton(
            onPressed: goToConfirmStopsScreen,
            child: const Text("Confirm and Proceed"),
          ),
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
                initialZoom: 10.0,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                if (pickUpLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: pickUpLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.green, size: 40),
                      ),
                    ],
                  ),
                if (dropOffLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: dropOffLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.red, size: 40),
                      ),
                    ],
                  ),
                if (routePoints.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: routePoints,
                        color: Colors.blue,
                        strokeWidth: 4.0,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/

/*
//This ensures the route remains efficient and visually clear, with all markers and connections displayed properly on the map.
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';
import 'location_picker_screen.dart';
import 'confirm_stops_screen.dart';

class PublishRideScreen extends StatefulWidget {
  const PublishRideScreen({super.key});

  @override
  State<PublishRideScreen> createState() => _PublishRideScreenState();
}

class _PublishRideScreenState extends State<PublishRideScreen> {
  LatLng? pickUpLocation;
  LatLng? dropOffLocation;
  List<LatLng> stopPoints = [];
  List<LatLng> routePoints = [];
  String distance = '';
  String duration = '';

  final MapController _mapController = MapController();
  final ImagePicker _picker = ImagePicker();
  File? _imageFile;

  Future<void> fetchRouteDetails() async {
    if (pickUpLocation == null || dropOffLocation == null) return;

    String coordinates = [
      '${pickUpLocation!.longitude},${pickUpLocation!.latitude}',
      ...stopPoints.map((stop) => '${stop.longitude},${stop.latitude}'),
      '${dropOffLocation!.longitude},${dropOffLocation!.latitude}',
    ].join(';');

    try {
      final response = await Dio().get(
        'https://router.project-osrm.org/route/v1/driving/$coordinates',
        queryParameters: {'overview': 'simplified', 'geometries': 'geojson'},
      );

      final route = response.data['routes'][0];
      final geometry = route['geometry']['coordinates'];

      setState(() {
        routePoints = geometry.map<LatLng>((coord) {
          return LatLng(coord[1], coord[0]);
        }).toList();

        distance = (route['distance'] / 1000).toStringAsFixed(2);
        duration = (route['duration'] / 60).toStringAsFixed(0);
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to fetch route details.")),
      );
    }
  }

  Future<LatLng?> selectLocation(BuildContext context, String title) async {
    LatLng? selectedLocation;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LocationPickerScreen(
          title: title,
          onLocationSelected: (location) {
            selectedLocation = location;
          },
        ),
      ),
    );

    return selectedLocation;
  }

  void addStop() async {
    final stop = await selectLocation(context, "Add Stop Location");
    if (stop != null) {
      setState(() {
        stopPoints.add(stop);
      });
      fetchRouteDetails();
    }
  }

  void removeStop(int index) {
    setState(() {
      stopPoints.removeAt(index);
    });
    fetchRouteDetails();
  }

  Future<void> pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(
          source: ImageSource.gallery, imageQuality: 80);
      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
        });
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  void goToConfirmStopsScreen() {
    if (pickUpLocation != null && dropOffLocation != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ConfirmStopsScreen(
            pickUpLocation: pickUpLocation!,
            dropOffLocation: dropOffLocation!,
            stopPoints: stopPoints,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content:
                Text("Please select both Pick-Up and Drop-Off locations.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Publish Your Ride")),
      body: Column(
        children: [
          ListTile(
            title: const Text("Pick-Up Location"),
            subtitle: Text(
              pickUpLocation != null
                  ? "${pickUpLocation!.latitude}, ${pickUpLocation!.longitude}"
                  : "Select Pick-Up Location",
            ),
            onTap: () async {
              final location =
                  await selectLocation(context, "Pick-Up Location");
              if (location != null) {
                setState(() {
                  pickUpLocation = location;
                });
                fetchRouteDetails();
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.green),
          ),
          ListTile(
            title: const Text("Drop-Off Location"),
            subtitle: Text(
              dropOffLocation != null
                  ? "${dropOffLocation!.latitude}, ${dropOffLocation!.longitude}"
                  : "Select Drop-Off Location",
            ),
            onTap: () async {
              final location =
                  await selectLocation(context, "Drop-Off Location");
              if (location != null) {
                setState(() {
                  dropOffLocation = location;
                });
                fetchRouteDetails();
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.red),
          ),
          ListTile(
            title: const Text("Add Stops"),
            onTap: addStop,
            trailing: const Icon(Icons.add_location_alt),
          ),
          ...stopPoints.asMap().entries.map((entry) {
            final index = entry.key;
            final stop = entry.value;
            return ListTile(
              title: Text("Stop ${index + 1}"),
              subtitle: Text("${stop.latitude}, ${stop.longitude}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => removeStop(index),
              ),
            );
          }).toList(),
          ListTile(
            title: const Text("Select Ride Image"),
            onTap: pickImage,
            trailing: const Icon(Icons.photo_library),
          ),
          if (_imageFile != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.file(_imageFile!, height: 150, width: 150),
            ),
          if (pickUpLocation != null && dropOffLocation != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Distance: $distance km | Duration: $duration mins",
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ElevatedButton(
            onPressed: goToConfirmStopsScreen,
            child: const Text("Confirm and Proceed"),
          ),
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
                initialZoom: 10.0,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                if (pickUpLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: pickUpLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.green, size: 40),
                      ),
                    ],
                  ),
                if (dropOffLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: dropOffLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.red, size: 40),
                      ),
                    ],
                  ),
                for (final stop in stopPoints)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: stop,
                        child: const Icon(Icons.location_pin,
                            color: Colors.orange, size: 40),
                      ),
                    ],
                  ),
                if (routePoints.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: routePoints,
                        color: Colors.blue,
                        strokeWidth: 4.0,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/
/*

// working but no recentre
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';
import 'location_picker_screen.dart';
import 'confirm_stops_screen.dart';

class PublishRideScreen extends StatefulWidget {
  const PublishRideScreen({super.key});

  @override
  State<PublishRideScreen> createState() => _PublishRideScreenState();
}

class _PublishRideScreenState extends State<PublishRideScreen> {
  LatLng? pickUpLocation;
  LatLng? dropOffLocation;
  List<LatLng> stopPoints = [];
  List<LatLng> routePoints = [];
  String distance = '';
  String duration = '';

  final MapController _mapController = MapController();
  final ImagePicker _picker = ImagePicker();
  File? _imageFile;

  Future<void> fetchRouteDetails() async {
    if (pickUpLocation == null || dropOffLocation == null) return;

    String coordinates = [
      '${pickUpLocation!.longitude},${pickUpLocation!.latitude}',
      ...stopPoints.map((stop) => '${stop.longitude},${stop.latitude}'),
      '${dropOffLocation!.longitude},${dropOffLocation!.latitude}',
    ].join(';');

    try {
      final response = await Dio().get(
        'https://router.project-osrm.org/route/v1/driving/$coordinates',
        queryParameters: {'overview': 'simplified', 'geometries': 'geojson'},
      );

      final route = response.data['routes'][0];
      final geometry = route['geometry']['coordinates'];

      setState(() {
        routePoints = geometry.map<LatLng>((coord) {
          return LatLng(coord[1], coord[0]);
        }).toList();

        distance = (route['distance'] / 1000).toStringAsFixed(2);
        duration = (route['duration'] / 60).toStringAsFixed(0);
      });

      updateMapBounds();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to fetch route details.")),
      );
    }
  }

  void updateMapBounds() {
    final bounds = LatLngBounds();

    if (pickUpLocation != null) bounds.extend(pickUpLocation!);
    if (dropOffLocation != null) bounds.extend(dropOffLocation!);
    for (final stop in stopPoints) {
      bounds.extend(stop);
    }
    for (final routePoint in routePoints) {
      bounds.extend(routePoint);
    }

    if (bounds.isValid) {
      _mapController.fitBounds(bounds,
          options: const FitBoundsOptions(padding: EdgeInsets.all(20)));
    }
  }

  Future<LatLng?> selectLocation(BuildContext context, String title) async {
    LatLng? selectedLocation;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LocationPickerScreen(
          title: title,
          onLocationSelected: (location) {
            selectedLocation = location;
          },
        ),
      ),
    );

    return selectedLocation;
  }

  void addStop() async {
    final stop = await selectLocation(context, "Add Stop Location");
    if (stop != null) {
      setState(() {
        stopPoints.add(stop);
      });
      fetchRouteDetails();
    }
  }

  void removeStop(int index) {
    setState(() {
      stopPoints.removeAt(index);
    });
    fetchRouteDetails();
  }

  Future<void> pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(
          source: ImageSource.gallery, imageQuality: 80);
      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
        });
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  void goToConfirmStopsScreen() {
    if (pickUpLocation != null && dropOffLocation != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ConfirmStopsScreen(
            pickUpLocation: pickUpLocation!,
            dropOffLocation: dropOffLocation!,
            stopPoints: stopPoints,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content:
                Text("Please select both Pick-Up and Drop-Off locations.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Publish Your Ride")),
      body: Column(
        children: [
          ListTile(
            title: const Text("Pick-Up Location"),
            subtitle: Text(
              pickUpLocation != null
                  ? "${pickUpLocation!.latitude}, ${pickUpLocation!.longitude}"
                  : "Select Pick-Up Location",
            ),
            onTap: () async {
              final location =
                  await selectLocation(context, "Pick-Up Location");
              if (location != null) {
                setState(() {
                  pickUpLocation = location;
                });
                fetchRouteDetails();
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.green),
          ),
          ListTile(
            title: const Text("Drop-Off Location"),
            subtitle: Text(
              dropOffLocation != null
                  ? "${dropOffLocation!.latitude}, ${dropOffLocation!.longitude}"
                  : "Select Drop-Off Location",
            ),
            onTap: () async {
              final location =
                  await selectLocation(context, "Drop-Off Location");
              if (location != null) {
                setState(() {
                  dropOffLocation = location;
                });
                fetchRouteDetails();
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.red),
          ),
          ListTile(
            title: const Text("Add Stops"),
            onTap: addStop,
            trailing: const Icon(Icons.add_location_alt),
          ),
          ...stopPoints.asMap().entries.map((entry) {
            final index = entry.key;
            final stop = entry.value;
            return ListTile(
              title: Text("Stop ${index + 1}"),
              subtitle: Text("${stop.latitude}, ${stop.longitude}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => removeStop(index),
              ),
            );
          }).toList(),
          ListTile(
            title: const Text("Select Ride Image"),
            onTap: pickImage,
            trailing: const Icon(Icons.photo_library),
          ),
          if (_imageFile != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.file(_imageFile!, height: 150, width: 150),
            ),
          if (pickUpLocation != null && dropOffLocation != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Distance: $distance km | Duration: $duration mins",
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ElevatedButton(
            onPressed: goToConfirmStopsScreen,
            child: const Text("Confirm and Proceed"),
          ),
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
                initialZoom: 10.0,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                if (pickUpLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: pickUpLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.green, size: 40),
                      ),
                    ],
                  ),
                if (dropOffLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: dropOffLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.red, size: 40),
                      ),
                    ],
                  ),
                for (final stop in stopPoints)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: stop,
                        child: const Icon(Icons.location_pin,
                            color: Colors.orange, size: 40),
                      ),
                    ],
                  ),
                if (routePoints.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: routePoints,
                        color: Colors.blue,
                        strokeWidth: 4.0,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/

// //commented after making folders

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:dio/dio.dart';
// import 'location_picker_screen.dart';
// import 'confirm_stops_screen.dart';

// class PublishRideScreen extends StatefulWidget {
//   const PublishRideScreen({super.key});

//   @override
//   State<PublishRideScreen> createState() => _PublishRideScreenState();
// }

// class _PublishRideScreenState extends State<PublishRideScreen> {
//   LatLng? pickUpLocation;
//   LatLng? dropOffLocation;
//   List<LatLng> stopPoints = [];
//   List<LatLng> routePoints = [];
//   String distance = '';
//   String duration = '';

//   final MapController _mapController = MapController();
//   final ImagePicker _picker = ImagePicker();
//   File? _imageFile;

//   Future<void> fetchRouteDetails() async {
//     if (pickUpLocation == null || dropOffLocation == null) return;

//     String coordinates = [
//       '${pickUpLocation!.longitude},${pickUpLocation!.latitude}',
//       ...stopPoints.map((stop) => '${stop.longitude},${stop.latitude}'),
//       '${dropOffLocation!.longitude},${dropOffLocation!.latitude}',
//     ].join(';');

//     try {
//       final response = await Dio().get(
//         'https://router.project-osrm.org/route/v1/driving/$coordinates',
//         queryParameters: {'overview': 'simplified', 'geometries': 'geojson'},
//       );

//       final route = response.data['routes'][0];
//       final geometry = route['geometry']['coordinates'];

//       setState(() {
//         routePoints = geometry.map<LatLng>((coord) {
//           return LatLng(coord[1], coord[0]);
//         }).toList();

//         distance = (route['distance'] / 1000).toStringAsFixed(2);
//         duration = (route['duration'] / 60).toStringAsFixed(0);
//       });

//       updateMapCenterAndZoom();
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to fetch route details.")),
//       );
//     }
//   }

//   void updateMapCenterAndZoom() {
//     final allPoints = [
//       if (pickUpLocation != null) pickUpLocation!,
//       if (dropOffLocation != null) dropOffLocation!,
//       ...stopPoints,
//       ...routePoints
//     ];

//     if (allPoints.isEmpty) return;

//     final latitudes = allPoints.map((p) => p.latitude);
//     final longitudes = allPoints.map((p) => p.longitude);

//     final southWest = LatLng(latitudes.reduce((a, b) => a < b ? a : b),
//         longitudes.reduce((a, b) => a < b ? a : b));
//     final northEast = LatLng(latitudes.reduce((a, b) => a > b ? a : b),
//         longitudes.reduce((a, b) => a > b ? a : b));

//     final centerLat = (southWest.latitude + northEast.latitude) / 2;
//     final centerLng = (southWest.longitude + northEast.longitude) / 2;

//     final zoomLevel = 10.0; // Adjust this as needed for better visibility

//     _mapController.move(LatLng(centerLat, centerLng), zoomLevel);
//   }

//   Future<LatLng?> selectLocation(BuildContext context, String title) async {
//     LatLng? selectedLocation;

//     await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => LocationPickerScreen(
//           title: title,
//           onLocationSelected: (location) {
//             selectedLocation = location;
//           },
//         ),
//       ),
//     );

//     return selectedLocation;
//   }

//   void addStop() async {
//     final stop = await selectLocation(context, "Add Stop Location");
//     if (stop != null) {
//       setState(() {
//         stopPoints.add(stop);
//       });
//       fetchRouteDetails();
//     }
//   }

//   void removeStop(int index) {
//     setState(() {
//       stopPoints.removeAt(index);
//     });
//     fetchRouteDetails();
//   }

//   Future<void> pickImage() async {
//     try {
//       final pickedFile = await _picker.pickImage(
//           source: ImageSource.gallery, imageQuality: 80);
//       if (pickedFile != null) {
//         setState(() {
//           _imageFile = File(pickedFile.path);
//         });
//       }
//     } catch (e) {
//       print('Error picking image: $e');
//     }
//   }

//   void goToConfirmStopsScreen() {
//     if (pickUpLocation != null && dropOffLocation != null) {
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => ConfirmStopsScreen(
//             pickUpLocation: pickUpLocation!,
//             dropOffLocation: dropOffLocation!,
//             stopPoints: stopPoints,
//           ),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//             content:
//                 Text("Please select both Pick-Up and Drop-Off locations.")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Publish Your Ride")),
//       body: Column(
//         children: [
//           // UI for Pick-Up, Drop-Off, Add Stops, etc.
//           ListTile(
//             title: const Text("Pick-Up Location"),
//             subtitle: Text(
//               pickUpLocation != null
//                   ? "${pickUpLocation!.latitude}, ${pickUpLocation!.longitude}"
//                   : "Select Pick-Up Location",
//             ),
//             onTap: () async {
//               final location =
//                   await selectLocation(context, "Pick-Up Location");
//               if (location != null) {
//                 setState(() {
//                   pickUpLocation = location;
//                 });
//                 fetchRouteDetails();
//               }
//             },
//           ),
//           Expanded(
//             child: FlutterMap(
//               mapController: _mapController,
//               options: MapOptions(
//                 initialCameraPosition: CameraPosition(
//                   center: LatLng(19.0760, 72.8777), // Initial center position
//                   zoom: 10.0, // Initial zoom level
//                 ),
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate:
//                       "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                   subdomains: ['a', 'b', 'c'],
//                 ),
//                 // Add markers or other layers as needed
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

//This ensures the route remains efficient and visually clear, with all markers and connections displayed properly on the map.
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';
import 'package:outstation_app/services/map_controller_extensions.dart';
import 'location_picker_screen.dart';
import 'route_publishing_coordinator.dart';
import 'publish_date_time.dart';
import 'package:geocoding/geocoding.dart';

class PublishRideScreen extends StatefulWidget {
  const PublishRideScreen(
      {super.key, required Map<String, dynamic> selectedVehicle});

  @override
  State<PublishRideScreen> createState() => _PublishRideScreenState();
}

class _PublishRideScreenState extends State<PublishRideScreen> {
  LatLng? pickUpLocation;
  LatLng? dropOffLocation;
  List<LatLng> stopPoints = [];
  List<String> stopPointNames = []; // New: store names for stop points
  String pickUpPlaceName = "Select Pick-Up Location";
  String dropOffPlaceName = "Select Drop-Off Location";
  List<LatLng> routePoints = [];
  double distance = 0;
  String duration = '';

  final MapController _mapController = MapController();
  final ImagePicker _picker = ImagePicker();
  final _coordinator = RoutePublishingCoordinator();

  File? _imageFile;

  Future<String> getPlaceName(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        String name = "${place.name}, ${place.locality}, ${place.country}";
        return name;
      } else {
        return "";
      }
    } catch (e) {
      return "";
    }
  }

  //recenter
  void recenterMap() {
    if (routePoints.isNotEmpty) {
      final bounds = LatLngBounds.fromPoints(routePoints);
      _mapController.fitBounds(
        bounds,
        options: FitBoundsOptions(padding: EdgeInsets.all(50.0)),
      );
    }
  }

  Future<void> fetchRouteDetails() async {
    if (pickUpLocation == null || dropOffLocation == null) return;

    String coordinates = [
      '${pickUpLocation!.longitude},${pickUpLocation!.latitude}',
      ...stopPoints.map((stop) => '${stop.longitude},${stop.latitude}'),
      '${dropOffLocation!.longitude},${dropOffLocation!.latitude}',
    ].join(';');

    try {
      final response = await Dio().get(
        'https://router.project-osrm.org/route/v1/driving/$coordinates',
        queryParameters: {'overview': 'simplified', 'geometries': 'geojson'},
      );

      final route = response.data['routes'][0];
      final geometry = route['geometry']['coordinates'];

      setState(() {
        routePoints = geometry.map<LatLng>((coord) {
          return LatLng(coord[1], coord[0]);
        }).toList();

        distance = (route['distance'] / 1000);
        duration = (route['duration'] / 60).toStringAsFixed(0);
      });

      recenterMap(); // Recenter the map after fetching route details
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to fetch route details.")),
      );
    }
  }

  Future<LatLng?> selectLocation(BuildContext context, String title) async {
    LatLng? selectedLocation;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LocationPickerScreen(
          title: title,
          onLocationSelected: (location) {
            selectedLocation = location;
          },
        ),
      ),
    );

    return selectedLocation;
  }

  void addStop() async {
    final stop = await selectLocation(context, "Add Stop Location");
    if (stop != null) {
      final placeName = await getPlaceName(stop.latitude, stop.longitude);
      setState(() {
        stopPoints.add(stop);
        stopPointNames.add(placeName);
      });
      fetchRouteDetails();
    }
  }

  void removeStop(int index) {
    setState(() {
      stopPoints.removeAt(index);
      stopPointNames.removeAt(index);
    });
    fetchRouteDetails();
  }

  Future<void> pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(
          source: ImageSource.gallery, imageQuality: 80);
      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
        });
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  void goToConfirmStopsScreen() async {
    if (pickUpLocation != null && dropOffLocation != null) {
      // Update coordinator with location data
      await _coordinator.updateLocationData(
        pickupLocation: pickUpLocation!,
        pickupDescription: "Pickup Location",
        dropoffLocation: dropOffLocation!,
        dropoffDescription: "Dropoff Location",
        intermediateStops: stopPoints
            .map((stop) => {
                  'latitude': stop.latitude,
                  'longitude': stop.longitude,
                  'description': "Stop"
                })
            .toList(),
        distance: distance,
      );

      // Navigate to datetime screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DateTimePickerScreen()),
      );
    }
  }

  void updatePickUpLocation(LatLng? location) async {
    if (location != null) {
      final placeName =
          await getPlaceName(location.latitude, location.longitude);
      setState(() {
        pickUpLocation = location;
        pickUpPlaceName = placeName;
      });
      fetchRouteDetails();
    }
  }

  void updateDropOffLocation(LatLng? location) async {
    if (location != null) {
      final placeName =
          await getPlaceName(location.latitude, location.longitude);
      setState(() {
        dropOffLocation = location;
        dropOffPlaceName = placeName;
      });
      fetchRouteDetails();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Publish Your Ride")),
      body: Column(
        children: [
          ListTile(
            title: const Text("Pick-Up Location"),
            subtitle: Text(pickUpPlaceName),
            onTap: () async {
              final location =
                  await selectLocation(context, "Pick-Up Location");
              if (location != null) {
                updatePickUpLocation(location);
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.green),
          ),

          ListTile(
            title: const Text("Drop-Off Location"),
            subtitle: Text(dropOffPlaceName), // Use the stored place name
            onTap: () async {
              final location =
                  await selectLocation(context, "Drop-Off Location");
              if (location != null) {
                updateDropOffLocation(location);
              }
            },
            trailing: const Icon(Icons.location_on, color: Colors.red),
          ),

          ListTile(
            title: const Text("Add Stops"),
            onTap: addStop,
            trailing: const Icon(Icons.add_location_alt),
          ),
          ...stopPoints.asMap().entries.map((entry) {
            final index = entry.key;
            return ListTile(
              title: Text("Stop ${index + 1}"),
              subtitle: Text(stopPointNames[index]),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => removeStop(index),
              ),
            );
          }),

          ListTile(
            title: const Text("Select Ride Image"),
            onTap: pickImage,
            trailing: const Icon(Icons.photo_library),
          ),
          if (_imageFile != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.file(_imageFile!, height: 150, width: 150),
            ),
          if (pickUpLocation != null && dropOffLocation != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Distance: $distance km | Duration: $duration mins",
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ElevatedButton(
            onPressed: goToConfirmStopsScreen,
            child: const Text("Confirm and Proceed"),
          ),
          // Expanded(
          //   child: FlutterMap(
          //     mapController: _mapController,
          //     options: MapOptions(
          //       initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
          //       initialZoom: 10.0,
          //     ),
          //     children: [
          //       TileLayer(
          //         urlTemplate:
          //             "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
          //         subdomains: ['a', 'b', 'c'],
          //       ),
          //       if (pickUpLocation != null)
          //         MarkerLayer(
          //           markers: [
          //             Marker(
          //               point: pickUpLocation!,
          //               child: const Icon(Icons.location_pin,
          //                   color: Colors.green, size: 40),
          //             ),
          //           ],
          //         ),
          //       if (dropOffLocation != null)
          //         MarkerLayer(
          //           markers: [
          //             Marker(
          //               point: dropOffLocation!,
          //               child: const Icon(Icons.location_pin,
          //                   color: Colors.red, size: 40),
          //             ),
          //           ],
          //         ),
          //       for (final stop in stopPoints)
          //         MarkerLayer(
          //           markers: [
          //             Marker(
          //               point: stop,
          //               child: const Icon(Icons.location_pin,
          //                   color: Colors.orange, size: 40),
          //             ),
          //           ],
          //         ),
          //       if (routePoints.isNotEmpty)
          //         PolylineLayer(
          //           polylines: [
          //             Polyline(
          //               points: routePoints,
          //               color: Colors.blue,
          //               strokeWidth: 4.0,
          //             ),
          //           ],
          //         ),
          //     ],
          //   ),
          // ),
          //atharwa expanded
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
                initialZoom: 10.0,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),
                if (pickUpLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: pickUpLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.green, size: 40),
                      ),
                    ],
                  ),
                if (dropOffLocation != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: dropOffLocation!,
                        child: const Icon(Icons.location_pin,
                            color: Colors.red, size: 40),
                      ),
                    ],
                  ),
                for (final stop in stopPoints)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: stop,
                        child: const Icon(Icons.location_pin,
                            color: Colors.orange, size: 40),
                      ),
                    ],
                  ),
                if (routePoints.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: routePoints,
                        color: Colors.blue,
                        strokeWidth: 4.0,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// //code for selected vehicle

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:dio/dio.dart';
// import 'location_picker_screen.dart';
// import 'confirm_stops_screen.dart';
// import 'route_publishing_coordinator.dart';
// import 'publish_date_time.dart';

// class PublishRideScreen extends StatefulWidget {
//   final Map<String, dynamic> selectedVehicle; // Accept selected vehicle details

//   const PublishRideScreen({Key? key, required this.selectedVehicle})
//       : super(key: key);

//   @override
//   State<PublishRideScreen> createState() => _PublishRideScreenState();
// }

// class _PublishRideScreenState extends State<PublishRideScreen> {
//   LatLng? pickUpLocation;
//   LatLng? dropOffLocation;
//   List<LatLng> stopPoints = [];
//   List<LatLng> routePoints = [];
//   String distance = '';
//   String duration = '';

//   final MapController _mapController = MapController();
//   final ImagePicker _picker = ImagePicker();
//   final _coordinator = RoutePublishingCoordinator();

//   File? _imageFile;

//   Future<void> fetchRouteDetails() async {
//     if (pickUpLocation == null || dropOffLocation == null) return;

//     String coordinates = [
//       '${pickUpLocation!.longitude},${pickUpLocation!.latitude}',
//       ...stopPoints.map((stop) => '${stop.longitude},${stop.latitude}'),
//       '${dropOffLocation!.longitude},${dropOffLocation!.latitude}',
//     ].join(';');

//     try {
//       final response = await Dio().get(
//         'https://router.project-osrm.org/route/v1/driving/$coordinates',
//         queryParameters: {'overview': 'simplified', 'geometries': 'geojson'},
//       );

//       final route = response.data['routes'][0];
//       final geometry = route['geometry']['coordinates'];

//       setState(() {
//         routePoints = geometry.map<LatLng>((coord) {
//           return LatLng(coord[1], coord[0]);
//         }).toList();

//         distance = (route['distance'] / 1000).toStringAsFixed(2);
//         duration = (route['duration'] / 60).toStringAsFixed(0);
//       });
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to fetch route details.")),
//       );
//     }
//   }

//   Future<LatLng?> selectLocation(BuildContext context, String title) async {
//     LatLng? selectedLocation;

//     await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => LocationPickerScreen(
//           title: title,
//           onLocationSelected: (location) {
//             selectedLocation = location;
//           },
//         ),
//       ),
//     );

//     return selectedLocation;
//   }

//   void addStop() async {
//     final stop = await selectLocation(context, "Add Stop Location");
//     if (stop != null) {
//       setState(() {
//         stopPoints.add(stop);
//       });
//       fetchRouteDetails();
//     }
//   }

//   void removeStop(int index) {
//     setState(() {
//       stopPoints.removeAt(index);
//     });
//     fetchRouteDetails();
//   }

//   Future<void> pickImage() async {
//     try {
//       final pickedFile = await _picker.pickImage(
//           source: ImageSource.gallery, imageQuality: 80);
//       if (pickedFile != null) {
//         setState(() {
//           _imageFile = File(pickedFile.path);
//         });
//       }
//     } catch (e) {
//       print('Error picking image: $e');
//     }
//   }

//   void goToConfirmStopsScreen() {
//     if (pickUpLocation != null && dropOffLocation != null) {
//       _coordinator.updateLocationData(
//         pickupLocation: pickUpLocation!,
//         pickupDescription: "Pickup Location",
//         dropoffLocation: dropOffLocation!,
//         dropoffDescription: "Dropoff Location",
//         intermediateStops: stopPoints
//             .map((stop) => {
//                   'latitude': stop.latitude,
//                   'longitude': stop.longitude,
//                   'description': "Stop"
//                 })
//             .toList(),
//       );

//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => PublishRideScreen(
//             selectedVehicle:
//                 yourSelectedVehicle, // Replace with actual selected vehicle data
//           ),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//             content: Text("Please select both pickup and drop-off locations.")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Publish Your Ride"),
//       ),
//       body: Column(
//         children: [
//           ListTile(
//             title: const Text("Selected Vehicle"),
//             subtitle: Text(
//               '${widget.selectedVehicle['name']} - ${widget.selectedVehicle['model']}',
//             ),
//           ),
//           ListTile(
//             title: const Text("Pick-Up Location"),
//             subtitle: Text(
//               pickUpLocation != null
//                   ? "${pickUpLocation!.latitude}, ${pickUpLocation!.longitude}"
//                   : "Select Pick-Up Location",
//             ),
//             onTap: () async {
//               final location =
//                   await selectLocation(context, "Pick-Up Location");
//               if (location != null) {
//                 setState(() {
//                   pickUpLocation = location;
//                 });
//                 fetchRouteDetails();
//               }
//             },
//             trailing: const Icon(Icons.location_on, color: Colors.green),
//           ),
//           ListTile(
//             title: const Text("Drop-Off Location"),
//             subtitle: Text(
//               dropOffLocation != null
//                   ? "${dropOffLocation!.latitude}, ${dropOffLocation!.longitude}"
//                   : "Select Drop-Off Location",
//             ),
//             onTap: () async {
//               final location =
//                   await selectLocation(context, "Drop-Off Location");
//               if (location != null) {
//                 setState(() {
//                   dropOffLocation = location;
//                 });
//                 fetchRouteDetails();
//               }
//             },
//             trailing: const Icon(Icons.location_on, color: Colors.red),
//           ),
//           ListTile(
//             title: const Text("Add Stops"),
//             onTap: addStop,
//             trailing: const Icon(Icons.add_location_alt),
//           ),
//           ...stopPoints.asMap().entries.map((entry) {
//             final index = entry.key;
//             final stop = entry.value;
//             return ListTile(
//               title: Text("Stop ${index + 1}"),
//               subtitle: Text("${stop.latitude}, ${stop.longitude}"),
//               trailing: IconButton(
//                 icon: const Icon(Icons.delete, color: Colors.red),
//                 onPressed: () => removeStop(index),
//               ),
//             );
//           }),
//           ListTile(
//             title: const Text("Select Ride Image"),
//             onTap: pickImage,
//             trailing: const Icon(Icons.photo_library),
//           ),
//           if (_imageFile != null)
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Image.file(_imageFile!, height: 150, width: 150),
//             ),
//           if (pickUpLocation != null && dropOffLocation != null)
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Text(
//                 "Distance: $distance km | Duration: $duration mins",
//                 style:
//                     const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//             ),
//           ElevatedButton(
//             onPressed: goToConfirmStopsScreen,
//             child: const Text("Confirm and Proceed"),
//           ),
//           Expanded(
//             child: FlutterMap(
//               mapController: _mapController,
//               options: MapOptions(
//                 initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
//                 initialZoom: 10.0,
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate:
//                       "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                   subdomains: ['a', 'b', 'c'],
//                 ),
//                 if (pickUpLocation != null)
//                   MarkerLayer(
//                     markers: [
//                       Marker(
//                         point: pickUpLocation!,
//                         child: const Icon(Icons.location_pin,
//                             color: Colors.green, size: 40),
//                       ),
//                     ],
//                   ),
//                 if (dropOffLocation != null)
//                   MarkerLayer(
//                     markers: [
//                       Marker(
//                         point: dropOffLocation!,
//                         child: const Icon(Icons.location_pin,
//                             color: Colors.red, size: 40),
//                       ),
//                     ],
//                   ),
//                 for (final stop in stopPoints)
//                   MarkerLayer(
//                     markers: [
//                       Marker(
//                         point: stop,
//                         child: const Icon(Icons.location_pin,
//                             color: Colors.orange, size: 40),
//                       ),
//                     ],
//                   ),
//                 if (routePoints.isNotEmpty)
//                   PolylineLayer(
//                     polylines: [
//                       Polyline(
//                         points: routePoints,
//                         color: Colors.blue,
//                         strokeWidth: 4.0,
//                       ),
//                     ],
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:dio/dio.dart';
// import 'location_picker_screen.dart';
// import 'confirm_stops_screen.dart';
// import 'route_publishing_coordinator.dart';
// import 'publish_date_time.dart';

// class PublishRideScreen extends StatefulWidget {
//   final Map<String, dynamic> selectedVehicle;

//   const PublishRideScreen({super.key, required this.selectedVehicle});

//   @override
//   State<PublishRideScreen> createState() => _PublishRideScreenState();
// }

// class _PublishRideScreenState extends State<PublishRideScreen> {
//   LatLng? pickUpLocation;
//   LatLng? dropOffLocation;
//   List<LatLng> stopPoints = [];
//   List<LatLng> routePoints = [];
//   String distance = '';
//   String duration = '';

//   final MapController _mapController = MapController();
//   final ImagePicker _picker = ImagePicker();
//   final _coordinator = RoutePublishingCoordinator();

//   File? _imageFile;

//   Future<void> fetchRouteDetails() async {
//     if (pickUpLocation == null || dropOffLocation == null) return;

//     String coordinates = [
//       '${pickUpLocation!.longitude},${pickUpLocation!.latitude}',
//       ...stopPoints.map((stop) => '${stop.longitude},${stop.latitude}'),
//       '${dropOffLocation!.longitude},${dropOffLocation!.latitude}',
//     ].join(';');

//     try {
//       final response = await Dio().get(
//         'https://router.project-osrm.org/route/v1/driving/$coordinates',
//         queryParameters: {'overview': 'simplified', 'geometries': 'geojson'},
//       );

//       final route = response.data['routes'][0];
//       final geometry = route['geometry']['coordinates'];

//       setState(() {
//         routePoints = geometry.map<LatLng>((coord) {
//           return LatLng(coord[1], coord[0]);
//         }).toList();

//         distance = (route['distance'] / 1000).toStringAsFixed(2);
//         duration = (route['duration'] / 60).toStringAsFixed(0);
//       });
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to fetch route details.")),
//       );
//     }
//   }

//   Future<LatLng?> selectLocation(BuildContext context, String title) async {
//     LatLng? selectedLocation;

//     await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => LocationPickerScreen(
//           title: title,
//           onLocationSelected: (location) {
//             selectedLocation = location;
//           },
//         ),
//       ),
//     );

//     return selectedLocation;
//   }

//   void addStop() async {
//     final stop = await selectLocation(context, "Add Stop Location");
//     if (stop != null) {
//       setState(() {
//         stopPoints.add(stop);
//       });
//       fetchRouteDetails();
//     }
//   }

//   void removeStop(int index) {
//     setState(() {
//       stopPoints.removeAt(index);
//     });
//     fetchRouteDetails();
//   }

//   Future<void> pickImage() async {
//     try {
//       final pickedFile = await _picker.pickImage(
//           source: ImageSource.gallery, imageQuality: 80);
//       if (pickedFile != null) {
//         setState(() {
//           _imageFile = File(pickedFile.path);
//         });
//       }
//     } catch (e) {
//       print('Error picking image: $e');
//     }
//   }

//   void goToConfirmStopsScreen() {
//     if (pickUpLocation != null && dropOffLocation != null) {
//       _coordinator.updateLocationData(
//         pickupLocation: pickUpLocation!,
//         pickupDescription: "Pickup Location",
//         dropoffLocation: dropOffLocation!,
//         dropoffDescription: "Dropoff Location",
//         intermediateStops: stopPoints
//             .map((stop) => {
//                   'latitude': stop.latitude,
//                   'longitude': stop.longitude,
//                   'description': "Stop"
//                 })
//             .toList(),
//       );

//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => DateTimePickerScreen()),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//             content: Text("Please select both pickup and drop-off locations.")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Publish Your Ride"),
//       ),
//       body: Column(
//         children: [
//           ListTile(
//             title: const Text("Pick-Up Location"),
//             subtitle: Text(
//               pickUpLocation != null
//                   ? "${pickUpLocation!.latitude}, ${pickUpLocation!.longitude}"
//                   : "Select Pick-Up Location",
//             ),
//             onTap: () async {
//               final location =
//                   await selectLocation(context, "Pick-Up Location");
//               if (location != null) {
//                 setState(() {
//                   pickUpLocation = location;
//                 });
//                 fetchRouteDetails();
//               }
//             },
//             trailing: const Icon(Icons.location_on, color: Colors.green),
//           ),
//           ListTile(
//             title: const Text("Drop-Off Location"),
//             subtitle: Text(
//               dropOffLocation != null
//                   ? "${dropOffLocation!.latitude}, ${dropOffLocation!.longitude}"
//                   : "Select Drop-Off Location",
//             ),
//             onTap: () async {
//               final location =
//                   await selectLocation(context, "Drop-Off Location");
//               if (location != null) {
//                 setState(() {
//                   dropOffLocation = location;
//                 });
//                 fetchRouteDetails();
//               }
//             },
//             trailing: const Icon(Icons.location_on, color: Colors.red),
//           ),
//           ListTile(
//             title: const Text("Add Stops"),
//             onTap: addStop,
//             trailing: const Icon(Icons.add_location_alt),
//           ),
//           ...stopPoints.asMap().entries.map((entry) {
//             final index = entry.key;
//             final stop = entry.value;
//             return ListTile(
//               title: Text("Stop ${index + 1}"),
//               subtitle: Text("${stop.latitude}, ${stop.longitude}"),
//               trailing: IconButton(
//                 icon: const Icon(Icons.delete, color: Colors.red),
//                 onPressed: () => removeStop(index),
//               ),
//             );
//           }),
//           ListTile(
//             title: const Text("Select Ride Image"),
//             onTap: pickImage,
//             trailing: const Icon(Icons.photo_library),
//           ),
//           if (_imageFile != null)
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Image.file(_imageFile!, height: 150, width: 150),
//             ),
//           if (pickUpLocation != null && dropOffLocation != null)
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Text(
//                 "Distance: $distance km | Duration: $duration mins",
//                 style:
//                     const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//             ),
//           ElevatedButton(
//             onPressed: goToConfirmStopsScreen,
//             child: const Text("Confirm and Proceed"),
//           ),
//           Expanded(
//             child: FlutterMap(
//               mapController: _mapController,
//               options: MapOptions(
//                 initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
//                 initialZoom: 10.0,
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate:
//                       "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                   subdomains: ['a', 'b', 'c'],
//                 ),
//                 if (pickUpLocation != null)
//                   MarkerLayer(
//                     markers: [
//                       Marker(
//                         point: pickUpLocation!,
//                         width: 40,
//                         height: 40,
//                         builder: (_) => const Icon(Icons.location_pin,
//                             color: Colors.green, size: 40),
//                       ),
//                     ],
//                   ),
//                 if (dropOffLocation != null)
//                   MarkerLayer(
//                     markers: [
//                       Marker(
//                         point: dropOffLocation!,
//                         width: 40,
//                         height: 40,
//                         builder: (_) => const Icon(Icons.location_pin,
//                             color: Colors.red, size: 40),
//                       ),
//                     ],
//                   ),
//                 for (final stop in stopPoints)
//                   MarkerLayer(
//                     markers: [
//                       Marker(
//                         point: stop,
//                         width: 40,
//                         height: 40,
//                         builder: (_) => const Icon(Icons.location_pin,
//                             color: Colors.orange, size: 40),
//                       ),
//                     ],
//                   ),
//                 if (routePoints.isNotEmpty)
//                   PolylineLayer(
//                     polylines: [
//                       Polyline(
//                         points: routePoints,
//                         color: Colors.blue,
//                         strokeWidth: 4.0,
//                       ),
//                     ],
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
