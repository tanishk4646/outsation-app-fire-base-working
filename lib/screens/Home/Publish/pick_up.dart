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
            'Where Would you like to Pick-Up the Passengers,Pick a Location'),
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
