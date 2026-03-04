import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class ConfirmStopsScreen extends StatefulWidget {
  final LatLng pickUpLocation;
  final LatLng dropOffLocation;
  final List<LatLng> stopPoints;

  const ConfirmStopsScreen({
    super.key,
    required this.pickUpLocation,
    required this.dropOffLocation,
    required this.stopPoints, required Map<String, dynamic> selectedVehicle,
  });

  @override
  State<ConfirmStopsScreen> createState() => _ConfirmStopsScreenState();
}

class _ConfirmStopsScreenState extends State<ConfirmStopsScreen> {
  List<LatLng> stops = [];

  @override
  void initState() {
    super.initState();
    stops = [
      widget.pickUpLocation,
      ...widget.stopPoints,
      widget.dropOffLocation
    ];
  }

  void addStop() async {
    // Dummy example - in real implementation, navigate to a location picker.
    LatLng newStop = LatLng(18.5204, 73.8567); // Example stop (Pune location)
    setState(() {
      stops.insert(stops.length - 1, newStop); // Add before drop-off
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirm Stops"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Navigate back
          },
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "These are the places to stop. Confirm?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: stops.length,
              itemBuilder: (context, index) {
                final stop = stops[index];
                String stopTitle = (index == 0)
                    ? "Pick-Up Location"
                    : (index == stops.length - 1)
                        ? "Drop-Off Location"
                        : "Stop $index";
                return ListTile(
                  leading: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        (index == 0)
                            ? Icons.circle
                            : (index == stops.length - 1)
                                ? Icons.location_pin
                                : Icons.stop_circle,
                        color: (index == 0)
                            ? Colors.green
                            : (index == stops.length - 1)
                                ? Colors.red
                                : Colors.blue,
                      ),
                    ],
                  ),
                  title: Text(stopTitle),
                  subtitle: Text("${stop.latitude}, ${stop.longitude}"),
                  trailing: (index != 0 && index != stops.length - 1)
                      ? IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              stops.removeAt(index);
                            });
                          },
                        )
                      : null,
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: addStop,
                  icon: const Icon(Icons.add),
                  label: const Text("Add Stop"),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/publish_date_time');
                    // Navigate to next step or final confirmation
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Ride Confirmed!")),
                    );
                  },
                  icon: const Icon(Icons.check),
                  label: const Text("Confirm Ride"),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
