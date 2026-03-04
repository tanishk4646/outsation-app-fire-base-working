import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geocoding/geocoding.dart';
import 'package:dio/dio.dart';

class EditTripDetails extends StatefulWidget {
  final String tripId;

  const EditTripDetails({super.key, required this.tripId});

  @override
  State<EditTripDetails> createState() => _EditTripDetailsState();
}

class _EditTripDetailsState extends State<EditTripDetails> {
  late TextEditingController dateController;
  late TextEditingController timeController;
  List<Map<String, dynamic>> stopovers = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    dateController = TextEditingController();
    timeController = TextEditingController();
    fetchTripDetails();
  }

  Future<void> fetchTripDetails() async {
    await Future.delayed(const Duration(seconds: 2));

    Map<String, dynamic> fetchedData = {
      "date": "Wed, 25 December",
      "time": "08:00",
      "stopovers": [
        {
          "name": "Baramati",
          "address": "Samarth Nagar, Baramati, Maharashtra",
          "latitude": 18.1517,
          "longitude": 74.5767
        },
        {
          "name": "Saswad",
          "address": "6, Main Rd, Kumbharwada, Saswad, Maharashtra",
          "latitude": 18.3445,
          "longitude": 73.9512
        },
        {
          "name": "Pune",
          "address": "410, Police Colony, Swargate, Pune, Maharashtra",
          "latitude": 18.5204,
          "longitude": 73.8567
        },
      ],
    };

    setState(() {
      dateController.text = fetchedData["date"];
      timeController.text = fetchedData["time"];
      stopovers = List<Map<String, dynamic>>.from(fetchedData["stopovers"]);
      isLoading = false;
    });
  }

  Future<void> updateTripDetails() async {
    Map<String, dynamic> updatedData = {
      "date": dateController.text,
      "time": timeController.text,
      "stopovers": stopovers,
    };

    await Future.delayed(const Duration(seconds: 1));
    print("Updated Trip Details: $updatedData");

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Trip details updated successfully!")),
    );
    Navigator.pop(context);
  }

  Future<void> _showLocationPicker(int index) async {
    final currentLocation = LatLng(
      stopovers[index]["latitude"] ?? 18.5204,
      stopovers[index]["longitude"] ?? 73.8567,
    );

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (BuildContext context) {
        return LocationPickerDialog(
          initialLocation: currentLocation,
          title: "Pick Location for ${stopovers[index]["name"]}",
        );
      },
    );

    if (result != null) {
      setState(() {
        stopovers[index]["address"] = result["address"];
        stopovers[index]["latitude"] = result["location"].latitude;
        stopovers[index]["longitude"] = result["location"].longitude;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Trip Details"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Date",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  TextField(
                    controller: dateController,
                    decoration: const InputDecoration(hintText: "Enter Date"),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Time",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  TextField(
                    controller: timeController,
                    decoration: const InputDecoration(hintText: "Enter Time"),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Stopovers",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: stopovers.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextFormField(
                                  initialValue: stopovers[index]["name"],
                                  onChanged: (value) {
                                    setState(() {
                                      stopovers[index]["name"] = value;
                                    });
                                  },
                                  decoration: const InputDecoration(
                                    labelText: "Stopover Name",
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        stopovers[index]["address"] ?? "",
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.map),
                                      onPressed: () => _showLocationPicker(index),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.red),
                                      onPressed: () {
                                        setState(() {
                                          stopovers.removeAt(index);
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        stopovers.add({
                          "name": "",
                          "address": "",
                          "latitude": 18.5204,
                          "longitude": 73.8567,
                        });
                      });
                    },
                    icon: const Icon(Icons.add),
                    label: const Text("Add Stopover"),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: updateTripDetails,
                      child: const Text("Update Trip Details"),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class LocationPickerDialog extends StatefulWidget {
  final LatLng initialLocation;
  final String title;

  const LocationPickerDialog({
    super.key,
    required this.initialLocation,
    required this.title,
  });

  @override
  State<LocationPickerDialog> createState() => _LocationPickerDialogState();
}

class _LocationPickerDialogState extends State<LocationPickerDialog> {
  late LatLng selectedLocation;
  final MapController _mapController = MapController();
  final TextEditingController searchController = TextEditingController();
  String address = "";
  List<dynamic> searchResults = [];
  bool isSearching = false;

  @override
  void initState() {
    super.initState();
    selectedLocation = widget.initialLocation;
    _updateAddress();
  }

  Future<void> _updateAddress() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        selectedLocation.latitude,
        selectedLocation.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        setState(() {
          address =
              "${place.street}, ${place.subLocality}, ${place.locality}, ${place.administrativeArea}";
        });
      }
    } catch (e) {
      print("Error getting address: $e");
    }
  }

  Future<void> fetchLocationSuggestions(String query) async {
    if (query.isEmpty) {
      setState(() {
        searchResults = [];
        isSearching = false;
      });
      return;
    }

    setState(() {
      isSearching = true;
    });

    try {
      final response = await Dio().get(
        'https://nominatim.openstreetmap.org/search',
        queryParameters: {
          'q': query,
          'format': 'json',
          'limit': 5,
        },
      );

      setState(() {
        searchResults = response.data;
        isSearching = false;
      });
    } catch (e) {
      setState(() {
        isSearching = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to fetch suggestions.")),
        );
      }
    }
  }

  void _selectSearchResult(dynamic result) {
    final lat = double.parse(result['lat']);
    final lon = double.parse(result['lon']);
    
    setState(() {
      selectedLocation = LatLng(lat, lon);
      searchResults = [];
      searchController.clear();
      address = result['display_name'];
    });
    
    _mapController.move(selectedLocation, 15.0);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppBar(
            title: Text(widget.title),
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: "Search location",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchController.clear();
                          setState(() {
                            searchResults = [];
                          });
                        },
                      )
                    : null,
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                if (value.length >= 3) {  // Only search if 3 or more characters
                  fetchLocationSuggestions(value);
                } else {
                  setState(() {
                    searchResults = [];
                  });
                }
              },
            ),
          ),
          if (isSearching)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
          if (searchResults.isNotEmpty)
            Container(
              constraints: const BoxConstraints(maxHeight: 200),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: searchResults.length,
                itemBuilder: (context, index) {
                  final result = searchResults[index];
                  return ListTile(
                    title: Text(
                      result['display_name'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () => _selectSearchResult(result),
                  );
                },
              ),
            ),
          SizedBox(
            height: 300,  // Reduced height to accommodate search
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: selectedLocation,
                initialZoom: 13.0,
                onTap: (_, point) {
                  setState(() {
                    selectedLocation = point;
                  });
                  _updateAddress();
                },
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: const ['a', 'b', 'c'],
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: selectedLocation,
                      child: const Icon(
                        Icons.location_pin,
                        color: Colors.red,
                        size: 40,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  address,
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                      {
                        "location": selectedLocation,
                        "address": address,
                      },
                    );
                  },
                  child: const Text("Confirm Location"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/*
//working just simple
import 'package:flutter/material.dart';

class EditTripDetails extends StatefulWidget {
  final String tripId; // The ID of the trip to fetch details from the backend.

  const EditTripDetails({super.key, required this.tripId});

  @override
  State<EditTripDetails> createState() => _EditTripDetailsState();
}

class _EditTripDetailsState extends State<EditTripDetails> {
  late TextEditingController dateController;
  late TextEditingController timeController;
  List<Map<String, String>> stopovers = [];

  bool isLoading = true; // Show loading indicator while fetching data.

  @override
  void initState() {
    super.initState();
    dateController = TextEditingController();
    timeController = TextEditingController();
    fetchTripDetails();
  }

  Future<void> fetchTripDetails() async {
    // Simulate API call to fetch trip details.
    await Future.delayed(const Duration(seconds: 2)); // Simulated delay.

    // Example fetched data:
    Map<String, dynamic> fetchedData = {
      "date": "Wed, 25 December",
      "time": "08:00",
      "stopovers": [
        {"name": "Baramati", "address": "Samarth Nagar, Baramati, Maharashtra"},
        {
          "name": "Saswad",
          "address": "6, Main Rd, Kumbharwada, Saswad, Maharashtra"
        },
        {
          "name": "Pune",
          "address": "410, Police Colony, Swargate, Pune, Maharashtra"
        },
      ],
    };

    setState(() {
      dateController.text = fetchedData["date"];
      timeController.text = fetchedData["time"];
      stopovers = List<Map<String, String>>.from(fetchedData["stopovers"]);
      isLoading = false;
    });
  }

  Future<void> updateTripDetails() async {
    // Simulate API call to update trip details.
    Map<String, dynamic> updatedData = {
      "date": dateController.text,
      "time": timeController.text,
      "stopovers": stopovers,
    };

    // Here you can send `updatedData` to your backend.
    await Future.delayed(const Duration(seconds: 1)); // Simulated delay.
    print("Updated Trip Details: $updatedData");

    // Show success message or navigate back.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Trip details updated successfully!")),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Trip Details"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Date",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  TextField(
                    controller: dateController,
                    decoration: const InputDecoration(hintText: "Enter Date"),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Time",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  TextField(
                    controller: timeController,
                    decoration: const InputDecoration(hintText: "Enter Time"),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Stopovers",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: stopovers.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: TextFormField(
                            initialValue: stopovers[index]["name"],
                            onChanged: (value) {
                              setState(() {
                                stopovers[index]["name"] = value;
                              });
                            },
                            decoration: const InputDecoration(
                                labelText: "Stopover Name"),
                          ),
                          subtitle: TextFormField(
                            initialValue: stopovers[index]["address"],
                            onChanged: (value) {
                              setState(() {
                                stopovers[index]["address"] = value;
                              });
                            },
                            decoration: const InputDecoration(
                                labelText: "Stopover Address"),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                stopovers.removeAt(index);
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        stopovers.add({"name": "", "address": ""});
                      });
                    },
                    icon: const Icon(Icons.add),
                    label: const Text("Add Stopover"),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: updateTripDetails,
                      child: const Text("Update Trip Details"),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
*/


// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geocoding/geocoding.dart';

// class EditTripDetails extends StatefulWidget {
//   final String tripId;

//   const EditTripDetails({Key? key, required this.tripId}) : super(key: key);

//   @override
//   State<EditTripDetails> createState() => _EditTripDetailsState();
// }

// class _EditTripDetailsState extends State<EditTripDetails> {
//   late TextEditingController dateController;
//   late TextEditingController timeController;
//   LatLng? pickupLocation;
//   LatLng? dropOffLocation;
//   List<LatLng> stopovers = [];
//   List<Marker> markers = [];
//   final MapController mapController = MapController();

//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     dateController = TextEditingController();
//     timeController = TextEditingController();
//     fetchTripDetails();
//   }

//   Future<void> fetchTripDetails() async {
//     // Simulate fetching trip details
//     await Future.delayed(const Duration(seconds: 2));

//     // Example data
//     setState(() {
//       dateController.text = "Wed, 25 December";
//       timeController.text = "08:00";
//       pickupLocation = LatLng(18.1536, 74.5768); // Baramati
//       dropOffLocation = LatLng(18.5108, 73.8567); // Pune
//       stopovers = [
//         LatLng(18.2741, 74.0315), // Saswad
//       ];
//       markers = buildMarkers();
//       isLoading = false;
//     });
//   }

//   List<Marker> buildMarkers() {
//     final allMarkers = <Marker>[];

//     if (pickupLocation != null) {
//       allMarkers.add(
//         Marker(
//           point: pickupLocation!,
//           builder: (ctx) => const Icon(Icons.location_on, color: Colors.green),
//         ),
//       );
//     }

//     for (var stop in stopovers) {
//       allMarkers.add(
//         Marker(
//           point: stop,
//           builder: (ctx) => const Icon(Icons.location_on, color: Colors.blue),
//         ),
//       );
//     }

//     if (dropOffLocation != null) {
//       allMarkers.add(
//         Marker(
//           point: dropOffLocation!,
//           builder: (ctx) => const Icon(Icons.location_on, color: Colors.red),
//         ),
//       );
//     }

//     return allMarkers;
//   }

//   Future<LatLng?> selectLocation(BuildContext context, String title) async {
//     LatLng? selectedLocation;
//     await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => LocationPickerScreen(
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
//         stopovers.add(stop);
//         markers = buildMarkers();
//       });
//     }
//   }

//   void removeStop(int index) {
//     setState(() {
//       stopovers.removeAt(index);
//       markers = buildMarkers();
//     });
//   }

//   Future<void> updateTripDetails() async {
//     // Simulate API call to update trip details
//     print("Updated Trip Details:");
//     print("Pickup: $pickupLocation");
//     print("Stops: $stopovers");
//     print("Drop-off: $dropOffLocation");

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Trip details updated successfully!")),
//     );

//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Edit Trip Details")),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 Expanded(
//                   flex: 2,
//                   child: FlutterMap(
//                     mapController: mapController,
//                     options: MapOptions(
//                       center: pickupLocation ?? LatLng(0, 0),
//                       zoom: 10,
//                     ),
//                     layers: [
//                       TileLayerOptions(
//                         urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                         subdomains: ['a', 'b', 'c'],
//                       ),
//                       MarkerLayerOptions(markers: markers),
//                     ],
//                   ),
//                 ),
//                 Expanded(
//                   flex: 1,
//                   child: Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         TextField(
//                           controller: dateController,
//                           decoration: const InputDecoration(labelText: "Date"),
//                         ),
//                         TextField(
//                           controller: timeController,
//                           decoration: const InputDecoration(labelText: "Time"),
//                         ),
//                         const SizedBox(height: 10),
//                         ElevatedButton(
//                           onPressed: () async {
//                             final location = await selectLocation(context, "Set Pickup Location");
//                             if (location != null) {
//                               setState(() {
//                                 pickupLocation = location;
//                                 markers = buildMarkers();
//                               });
//                             }
//                           },
//                           child: const Text("Set Pickup Location"),
//                         ),
//                         ElevatedButton(
//                           onPressed: () async {
//                             final location = await selectLocation(context, "Set Drop-off Location");
//                             if (location != null) {
//                               setState(() {
//                                 dropOffLocation = location;
//                                 markers = buildMarkers();
//                               });
//                             }
//                           },
//                           child: const Text("Set Drop-off Location"),
//                         ),
//                         ElevatedButton(
//                           onPressed: addStop,
//                           child: const Text("Add Stop"),
//                         ),
//                         ElevatedButton(
//                           onPressed: updateTripDetails,
//                           child: const Text("Update Trip Details"),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }

// class LocationPickerScreen extends StatelessWidget {
//   final String title;
//   final Function(LatLng) onLocationSelected;

//   const LocationPickerScreen({
//     Key? key,
//     required this.title,
//     required this.onLocationSelected,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(title)),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             // Simulate a location selection
//             onLocationSelected(LatLng(18.5204, 73.8567)); // Pune
//             Navigator.pop(context);
//           },
//           child: const Text("Select Location"),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geocoding/geocoding.dart';

// class EditTripDetails extends StatefulWidget {
//   final String tripId;

//   const EditTripDetails({Key? key, required this.tripId}) : super(key: key);

//   @override
//   State<EditTripDetails> createState() => _EditTripDetailsState();
// }

// class _EditTripDetailsState extends State<EditTripDetails> {
//   late TextEditingController dateController;
//   late TextEditingController timeController;

//   LatLng? pickupLocation;
//   LatLng? dropOffLocation;
//   List<LatLng> stopovers = [];
//   final List<Marker> markers = [];
//   final MapController mapController = MapController();

//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     dateController = TextEditingController();
//     timeController = TextEditingController();
//     fetchTripDetails();
//   }

//   Future<void> fetchTripDetails() async {
//     // Simulate fetching trip details
//     await Future.delayed(const Duration(seconds: 2));
//     // Example data
//     setState(() {
//       dateController.text = "Wed, 25 December";
//       timeController.text = "08:00";
//       pickupLocation = LatLng(18.1536, 74.5768); // Baramati
//       dropOffLocation = LatLng(18.5108, 73.8567); // Pune
//       stopovers = [
//         LatLng(18.2741, 74.0315), // Saswad
//       ];
//       markers.clear();
//       markers.addAll(buildMarkers());
//       isLoading = false;
//     });
//   }

//   List<Marker> buildMarkers() {
//     final allMarkers = <Marker>[];
//     if (pickupLocation != null) {
//       allMarkers.add(
//         Marker(
//           point: pickupLocation!,
//           builder: (ctx) => const Icon(Icons.location_on, color: Colors.green),
//         ),
//       );
//     }
//     for (var stop in stopovers) {
//       allMarkers.add(
//         Marker(
//           point: stop,
//           builder: (ctx) => const Icon(Icons.location_on, color: Colors.blue),
//         ),
//       );
//     }
//     if (dropOffLocation != null) {
//       allMarkers.add(
//         Marker(
//           point: dropOffLocation!,
//           builder: (ctx) => const Icon(Icons.location_on, color: Colors.red),
//         ),
//       );
//     }
//     return allMarkers;
//   }

//   Future<LatLng?> selectLocation(BuildContext context, String title) async {
//     LatLng? selectedLocation;
//     await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => LocationPickerScreen(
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
//         stopovers.add(stop);
//         markers.clear();
//         markers.addAll(buildMarkers());
//       });
//     }
//   }

//   void removeStop(int index) {
//     setState(() {
//       stopovers.removeAt(index);
//       markers.clear();
//       markers.addAll(buildMarkers());
//     });
//   }

//   Future<void> updateTripDetails() async {
//     // Simulate API call to update trip details
//     print("Updated Trip Details:");
//     print("Pickup: $pickupLocation");
//     print("Stops: $stopovers");
//     print("Drop-off: $dropOffLocation");
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Trip details updated successfully!")),
//     );
//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Edit Trip Details")),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 Expanded(
//                   flex: 2,
//                   child: FlutterMap(
//                     mapController: mapController,
//                     options: MapOptions(
//                       initialCenter: pickupLocation ?? LatLng(0, 0),
//                       initialZoom: 10,
//                     ),
//                     children: [
//                       TileLayer(
//                         urlTemplate:
//                             "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                         subdomains: ['a', 'b', 'c'],
//                       ),
//                       MarkerLayer(markers: markers),
//                     ],
//                   ),
//                 ),
//                 Expanded(
//                   flex: 1,
//                   child: Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         TextField(
//                           controller: dateController,
//                           decoration: const InputDecoration(labelText: "Date"),
//                         ),
//                         TextField(
//                           controller: timeController,
//                           decoration: const InputDecoration(labelText: "Time"),
//                         ),
//                         const SizedBox(height: 10),
//                         ElevatedButton(
//                           onPressed: () async {
//                             final location = await selectLocation(
//                                 context, "Set Pickup Location");
//                             if (location != null) {
//                               setState(() {
//                                 pickupLocation = location;
//                                 markers.clear();
//                                 markers.addAll(buildMarkers());
//                               });
//                             }
//                           },
//                           child: const Text("Set Pickup Location"),
//                         ),
//                         ElevatedButton(
//                           onPressed: () async {
//                             final location = await selectLocation(
//                                 context, "Set Drop-off Location");
//                             if (location != null) {
//                               setState(() {
//                                 dropOffLocation = location;
//                                 markers.clear();
//                                 markers.addAll(buildMarkers());
//                               });
//                             }
//                           },
//                           child: const Text("Set Drop-off Location"),
//                         ),
//                         ElevatedButton(
//                           onPressed: addStop,
//                           child: const Text("Add Stop"),
//                         ),
//                         ElevatedButton(
//                           onPressed: updateTripDetails,
//                           child: const Text("Update Trip Details"),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }

// class LocationPickerScreen extends StatelessWidget {
//   final String title;
//   final Function(LatLng) onLocationSelected;

//   const LocationPickerScreen({
//     Key? key,
//     required this.title,
//     required this.onLocationSelected,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(title)),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             // Simulate a location selection
//             onLocationSelected(LatLng(18.5204, 73.8567)); // Pune
//             Navigator.pop(context);
//           },
//           child: const Text("Select Location"),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geocoding/geocoding.dart';

// class EditTripDetails extends StatefulWidget {
//   final String tripId;

//   const EditTripDetails({Key? key, required this.tripId}) : super(key: key);

//   @override
//   State<EditTripDetails> createState() => _EditTripDetailsState();
// }

// class _EditTripDetailsState extends State<EditTripDetails> {
//   late TextEditingController dateController;
//   late TextEditingController timeController;

//   LatLng? pickupLocation;
//   LatLng? dropOffLocation;
//   List<LatLng> stopovers = [];
//   final List<Marker> markers = [];
//   final MapController mapController = MapController();

//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     dateController = TextEditingController();
//     timeController = TextEditingController();
//     fetchTripDetails();
//   }

//   Future<void> fetchTripDetails() async {
//     // Simulate fetching trip details
//     await Future.delayed(const Duration(seconds: 2));
//     // Example data
//     setState(() {
//       dateController.text = "Wed, 25 December";
//       timeController.text = "08:00";
//       pickupLocation = LatLng(18.1536, 74.5768); // Baramati
//       dropOffLocation = LatLng(18.5108, 73.8567); // Pune
//       stopovers = [
//         LatLng(18.2741, 74.0315), // Saswad
//       ];
//       markers.clear();
//       markers.addAll(buildMarkers());
//       isLoading = false;
//     });
//   }

//   List<Marker> buildMarkers() {
//     final allMarkers = <Marker>[];
//     if (pickupLocation != null) {
//       allMarkers.add(
//         Marker(
//           point: pickupLocation!,
//           width: 40,
//           height: 40,
//           builder: (context) => const Icon(Icons.location_on, color: Colors.green),
//         ),
//       );
//     }
//     for (var stop in stopovers) {
//       allMarkers.add(
//         Marker(
//           point: stop,
//           width: 40,
//           height: 40,
//           builder: (context) => const Icon(Icons.location_on, color: Colors.blue),
//         ),
//       );
//     }
//     if (dropOffLocation != null) {
//       allMarkers.add(
//         Marker(
//           point: dropOffLocation!,
//           width: 40,
//           height: 40,
//           builder: (context) => const Icon(Icons.location_on, color: Colors.red),
//         ),
//       );
//     }
//     return allMarkers;
//   }

//   Future<LatLng?> selectLocation(BuildContext context, String title) async {
//     LatLng? selectedLocation;
//     await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => LocationPickerScreen(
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
//         stopovers.add(stop);
//         markers.clear();
//         markers.addAll(buildMarkers());
//       });
//     }
//   }

//   void removeStop(int index) {
//     setState(() {
//       stopovers.removeAt(index);
//       markers.clear();
//       markers.addAll(buildMarkers());
//     });
//   }

//   Future<void> updateTripDetails() async {
//     // Simulate API call to update trip details
//     print("Updated Trip Details:");
//     print("Pickup: $pickupLocation");
//     print("Stops: $stopovers");
//     print("Drop-off: $dropOffLocation");
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Trip details updated successfully!")),
//     );
//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Edit Trip Details")),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 Expanded(
//                   flex: 2,
//                   child: FlutterMap(
//                     mapController: mapController,
//                     options: MapOptions(
//                       initialCenter: pickupLocation ?? LatLng(0, 0),
//                       initialZoom: 10,
//                     ),
//                     children: [
//                       TileLayer(
//                         urlTemplate:
//                             "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                         subdomains: ['a', 'b', 'c'],
//                       ),
//                       MarkerLayer(markers: markers),
//                     ],
//                   ),
//                 ),
//                 Expanded(
//                   flex: 1,
//                   child: Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         TextField(
//                           controller: dateController,
//                           decoration: const InputDecoration(labelText: "Date"),
//                         ),
//                         TextField(
//                           controller: timeController,
//                           decoration: const InputDecoration(labelText: "Time"),
//                         ),
//                         const SizedBox(height: 10),
//                         ElevatedButton(
//                           onPressed: () async {
//                             final location = await selectLocation(
//                                 context, "Set Pickup Location");
//                             if (location != null) {
//                               setState(() {
//                                 pickupLocation = location;
//                                 markers.clear();
//                                 markers.addAll(buildMarkers());
//                               });
//                             }
//                           },
//                           child: const Text("Set Pickup Location"),
//                         ),
//                         ElevatedButton(
//                           onPressed: () async {
//                             final location = await selectLocation(
//                                 context, "Set Drop-off Location");
//                             if (location != null) {
//                               setState(() {
//                                 dropOffLocation = location;
//                                 markers.clear();
//                                 markers.addAll(buildMarkers());
//                               });
//                             }
//                           },
//                           child: const Text("Set Drop-off Location"),
//                         ),
//                         ElevatedButton(
//                           onPressed: addStop,
//                           child: const Text("Add Stop"),
//                         ),
//                         ElevatedButton(
//                           onPressed: updateTripDetails,
//                           child: const Text("Update Trip Details"),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }

// class LocationPickerScreen extends StatelessWidget {
//   final String title;
//   final Function(LatLng) onLocationSelected;

//   const LocationPickerScreen({
//     Key? key,
//     required this.title,
//     required this.onLocationSelected,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(title)),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             // Simulate a location selection
//             onLocationSelected(LatLng(18.5204, 73.8567)); // Pune
//             Navigator.pop(context);
//           },
//           child: const Text("Select Location"),
//         ),
//       ),
//     );
//   }
// }

// //mayur
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// class EditTripDetails extends StatefulWidget {
//   final String tripId; // The ID of the trip to fetch details from the backend.

//   const EditTripDetails({Key? key, required this.tripId}) : super(key: key);

//   @override
//   State<EditTripDetails> createState() => _EditTripDetailsState();
// }

// class _EditTripDetailsState extends State<EditTripDetails> {
//   late TextEditingController dateController;
//   late TextEditingController timeController;
//   List<Map<String, dynamic>> stopovers = [];
//   LatLng? startPoint;
//   LatLng? endPoint;
//   List<LatLng> routePoints = [];

//   final MapController _mapController = MapController();
//   bool isLoading = true; // Show loading indicator while fetching data.

//   @override
//   void initState() {
//     super.initState();
//     dateController = TextEditingController();
//     timeController = TextEditingController();
//     fetchTripDetails();
//   }

//   Future<void> fetchTripDetails() async {
//     // Simulate API call to fetch trip details.
//     await Future.delayed(const Duration(seconds: 2)); // Simulated delay.

//     // Example fetched data:
//     Map<String, dynamic> fetchedData = {
//       "date": "Wed, 25 December",
//       "time": "08:00",
//       "startPoint": {"latitude": 18.5204, "longitude": 73.8567}, // Pune
//       "endPoint": {"latitude": 19.0760, "longitude": 72.8777}, // Mumbai
//       "stopovers": [
//         {"name": "Lonavala", "latitude": 18.7520, "longitude": 73.4050},
//         {"name": "Khandala", "latitude": 18.7580, "longitude": 73.4030},
//       ],
//     };

//     setState(() {
//       dateController.text = fetchedData["date"];
//       timeController.text = fetchedData["time"];
//       startPoint = LatLng(fetchedData["startPoint"]["latitude"],
//           fetchedData["startPoint"]["longitude"]);
//       endPoint = LatLng(fetchedData["endPoint"]["latitude"],
//           fetchedData["endPoint"]["longitude"]);
//       stopovers = fetchedData["stopovers"];
//       routePoints = [
//         startPoint!,
//         ...stopovers.map((stop) => LatLng(stop["latitude"], stop["longitude"])),
//         endPoint!
//       ];
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Edit Trip Details")),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: TextFormField(
//                     controller: dateController,
//                     decoration: const InputDecoration(labelText: "Trip Date"),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: TextFormField(
//                     controller: timeController,
//                     decoration: const InputDecoration(labelText: "Trip Time"),
//                   ),
//                 ),
//                 const Padding(
//                   padding: EdgeInsets.all(8.0),
//                   child: Text(
//                     "Stopovers:",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//                 Expanded(
//                   child: FlutterMap(
//                     mapController: _mapController,
//                     options: MapOptions(
//                       initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
//                       initialZoom: 10.0,
//                     ),
//                     children: [
//                       TileLayer(
//                         urlTemplate:
//                             "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                         subdomains: ['a', 'b', 'c'],
//                       ),
//                       if (pickUpLocation != null)
//                         MarkerLayer(
//                           markers: [
//                             Marker(
//                               point: pickUpLocation!,
//                               child: const Icon(Icons.location_pin,
//                                   color: Colors.green, size: 40),
//                             ),
//                           ],
//                         ),
//                       if (dropOffLocation != null)
//                         MarkerLayer(
//                           markers: [
//                             Marker(
//                               point: dropOffLocation!,
//                               child: const Icon(Icons.location_pin,
//                                   color: Colors.red, size: 40),
//                             ),
//                           ],
//                         ),
//                       for (final stop in stopPoints)
//                         MarkerLayer(
//                           markers: [
//                             Marker(
//                               point: stop,
//                               child: const Icon(Icons.location_pin,
//                                   color: Colors.orange, size: 40),
//                             ),
//                           ],
//                         ),
//                       if (routePoints.isNotEmpty)
//                         PolylineLayer(
//                           polylines: [
//                             Polyline(
//                               points: routePoints,
//                               color: Colors.blue,
//                               strokeWidth: 4.0,
//                             ),
//                           ],
//                         ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }


//not workin map
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// class EditTripDetails extends StatefulWidget {
//   final String tripId; // The ID of the trip to fetch details from the backend.

//   const EditTripDetails({Key? key, required this.tripId}) : super(key: key);

//   @override
//   State<EditTripDetails> createState() => _EditTripDetailsState();
// }

// class _EditTripDetailsState extends State<EditTripDetails> {
//   late TextEditingController dateController;
//   late TextEditingController timeController;
//   List<Map<String, dynamic>> stopovers = [];
//   LatLng? startPoint;
//   LatLng? endPoint;
//   List<LatLng> routePoints = [];

//   final MapController _mapController = MapController();
//   bool isLoading = true; // Show loading indicator while fetching data.

//   @override
//   void initState() {
//     super.initState();
//     dateController = TextEditingController();
//     timeController = TextEditingController();
//     fetchTripDetails();
//   }

//   Future<void> fetchTripDetails() async {
//     // Simulate API call to fetch trip details.
//     await Future.delayed(const Duration(seconds: 2)); // Simulated delay.

//     // Example fetched data:
//     Map<String, dynamic> fetchedData = {
//       "date": "Wed, 25 December",
//       "time": "08:00",
//       "startPoint": {"latitude": 18.5204, "longitude": 73.8567}, // Pune
//       "endPoint": {"latitude": 19.0760, "longitude": 72.8777}, // Mumbai
//       "stopovers": [
//         {"name": "Lonavala", "latitude": 18.7520, "longitude": 73.4050},
//         {"name": "Khandala", "latitude": 18.7580, "longitude": 73.4030},
//       ],
//     };

//     setState(() {
//       dateController.text = fetchedData["date"];
//       timeController.text = fetchedData["time"];
//       startPoint = LatLng(fetchedData["startPoint"]["latitude"],
//           fetchedData["startPoint"]["longitude"]);
//       endPoint = LatLng(fetchedData["endPoint"]["latitude"],
//           fetchedData["endPoint"]["longitude"]);
//       stopovers = fetchedData["stopovers"];
//       routePoints = [
//         startPoint!,
//         ...stopovers.map((stop) => LatLng(stop["latitude"], stop["longitude"])),
//         endPoint!
//       ];
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     LatLng? pickUpLocation = startPoint;
//     LatLng? dropOffLocation = endPoint;
//     List<LatLng> stopPoints = stopovers
//         .map((stop) => LatLng(stop["latitude"], stop["longitude"]))
//         .toList();

//     return Scaffold(
//       appBar: AppBar(title: const Text("Edit Trip Details")),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: TextFormField(
//                     controller: dateController,
//                     decoration: const InputDecoration(labelText: "Trip Date"),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: TextFormField(
//                     controller: timeController,
//                     decoration: const InputDecoration(labelText: "Trip Time"),
//                   ),
//                 ),
//                 const Padding(
//                   padding: EdgeInsets.all(8.0),
//                   child: Text(
//                     "Stopovers:",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//                 Expanded(
//                   child: FlutterMap(
//                     mapController: _mapController,
//                     options: MapOptions(
//                       initialCenter: pickUpLocation ?? LatLng(19.0760, 72.8777),
//                       initialZoom: 10.0,
//                     ),
//                     children: [
//                       TileLayer(
//                         urlTemplate:
//                             "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                         subdomains: ['a', 'b', 'c'],
//                       ),
//                       if (pickUpLocation != null)
//                         MarkerLayer(
//                           markers: [
//                             Marker(
//                               point: pickUpLocation!,
//                               builder: (ctx) => const Icon(Icons.location_pin,
//                                   color: Colors.green, size: 40),
//                             ),
//                           ],
//                         ),
//                       if (dropOffLocation != null)
//                         MarkerLayer(
//                           markers: [
//                             Marker(
//                               point: dropOffLocation!,
//                               builder: (ctx) => const Icon(Icons.location_pin,
//                                   color: Colors.red, size: 40),
//                             ),
//                           ],
//                         ),
//                       for (final stop in stopPoints)
//                         MarkerLayer(
//                           markers: [
//                             Marker(
//                               point: stop,
//                               builder: (ctx) => const Icon(Icons.location_pin,
//                                   color: Colors.orange, size: 40),
//                             ),
//                           ],
//                         ),
//                       if (routePoints.isNotEmpty)
//                         PolylineLayer(
//                           polylines: [
//                             Polyline(
//                               points: routePoints,
//                               color: Colors.blue,
//                               strokeWidth: 4.0,
//                             ),
//                           ],
//                         ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }