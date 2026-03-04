import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../services/auth-service.dart';

class RideOfferScreen extends StatefulWidget {
  final String rideId;

  const RideOfferScreen({super.key, required this.rideId});

  @override
  State<RideOfferScreen> createState() => _RideOfferScreenState();
}

class _RideOfferScreenState extends State<RideOfferScreen> {
  Map<String, dynamic>? rideDetails;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchRideDetails();
  }

  Future<void> _fetchRideDetails() async {
    try {
      final details = await AuthService().getRideDetails(widget.rideId);
      setState(() {
        rideDetails = details;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        rideDetails = null;
        isLoading = false;
      });
    }
  }

  Map<String, String> _formatDateTime(String? date, String? time) {
    if (date == null || time == null) {
      return {'date': 'N/A', 'time': 'N/A'};
    }

    try {
      final DateTime journeyDate = DateTime.parse(date);
      
      // Handle time parsing
      TimeOfDay? timeOfDay;
      try {
        // First try parsing as full datetime string
        final DateTime dateTime = DateTime.parse(time);
        timeOfDay = TimeOfDay.fromDateTime(dateTime);
      } catch (e) {
        // If that fails, try parsing as time string (HH:mm:ss)
        final timeParts = time.split(':');
        if (timeParts.length >= 2) {
          timeOfDay = TimeOfDay(
            hour: int.parse(timeParts[0]),
            minute: int.parse(timeParts[1])
          );
        }
      }

      return {
        'date': DateFormat('EEEE, d MMMM').format(journeyDate),
        'time': timeOfDay?.format(context) ?? 'Invalid time'
      };
    } catch (e) {
      return {
        'date': 'Invalid date',
        'time': 'Invalid time'
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (rideDetails == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Ride Offer'),
        ),
        body: const Center(
          child: Text('Failed to load ride details'),
        ),
      );
    }

    final Map<String, String> dateTime = _formatDateTime(
      rideDetails!['journey_date'] as String?,
      rideDetails!['journey_time'] as String?
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ride Offer'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dateTime['date'] ?? 'N/A',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dateTime['time'] ?? 'N/A',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        (rideDetails!['pickup_location'] as Map<String, dynamic>)['description']?.toString() ?? 'N/A',
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      const SizedBox(height: 10),
                      const Icon(Icons.arrow_downward),
                      const SizedBox(height: 10),
                      Text(
                        (rideDetails!['dropoff_location'] as Map<String, dynamic>)['description']?.toString() ?? 'N/A',
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                  Text(
                    "${(rideDetails!['price'] as Map<String, dynamic>)['currency'] ?? ''}${(rideDetails!['price'] as Map<String, dynamic>)['amount'] ?? ''}",
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(),
              ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(rideDetails!['publisher_id']?.toString() ?? 'Unknown'),
                subtitle: const Text("Published this ride"),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.directions_car),
                title: Text(rideDetails!['car_id']?.toString() ?? 'Unknown'),
                subtitle: Text(
                  "Capacity: ${rideDetails!['num_passengers']?.toString() ?? 'N/A'}",
                ),
              ),
              if (rideDetails!['description']?.toString().isNotEmpty ?? false) ...[
                const Divider(),
                const SizedBox(height: 10),
                const Text(
                  "Description",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(rideDetails!['description']?.toString() ?? ''),
              ],
              if ((rideDetails!['intermediate_stops'] as List?)?.isNotEmpty ?? false) ...[
                const Divider(),
                const SizedBox(height: 10),
                const Text(
                  "Stops",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ...(rideDetails!['intermediate_stops'] as List).map<Widget>((stop) {
                  return ListTile(
                    leading: const Icon(Icons.location_on),
                    title: Text((stop as Map<String, dynamic>)['description']?.toString() ?? 'Unknown location'),
                  );
                }).toList(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/*
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../services/auth-service.dart';

class RideOfferScreen extends StatefulWidget {
  final String rideId;

  const RideOfferScreen({super.key, required this.rideId});

  @override
  State<RideOfferScreen> createState() => _RideOfferScreenState();
}

class _RideOfferScreenState extends State<RideOfferScreen> {
  Map<String, dynamic>? rideDetails;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchRideDetails();
  }

  Future<void> _fetchRideDetails() async {
    final details = await AuthService().getRideDetails(widget.rideId);
    setState(() {
      rideDetails = details;
      isLoading = false;
    });
  }

  Map<String, String> _formatDateTime(String? date, String? time) {
    if (date == null || time == null) {
      return {'date': 'N/A', 'time': 'N/A'};
    }

    try {
      final DateTime journeyDate = DateTime.parse(date);
      
      // Handle time parsing
      TimeOfDay? timeOfDay;
      try {
        // First try parsing as full datetime string
        final DateTime dateTime = DateTime.parse(time);
        timeOfDay = TimeOfDay.fromDateTime(dateTime);
      } catch (e) {
        // If that fails, try parsing as time string (HH:mm:ss)
        final timeParts = time.split(':');
        if (timeParts.length >= 2) {
          timeOfDay = TimeOfDay(
            hour: int.parse(timeParts[0]),
            minute: int.parse(timeParts[1])
          );
        }
      }

      final String formattedDate = DateFormat('EEEE, d MMMM').format(journeyDate);
      final String formattedTime = timeOfDay != null 
        ? timeOfDay.format(context)
        : 'Invalid time';
      
      return {
        'date': formattedDate,
        'time': formattedTime
      };
    } catch (e) {
      return {
        'date': 'Invalid date',
        'time': 'Invalid time'
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (rideDetails == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Ride Offer'),
        ),
        body: const Center(
          child: Text('Failed to load ride details'),
        ),
      );
    }

    final Map<String, String> dateTime = _formatDateTime(
      rideDetails!['journey_date'], 
      rideDetails!['journey_time']
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ride Offer'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dateTime['date'] ?? '',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dateTime['time'] ?? '',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        rideDetails!['pickup_location']['description'],
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      const SizedBox(height: 10),
                      const Icon(Icons.arrow_downward),
                      const SizedBox(height: 10),
                      Text(
                        rideDetails!['dropoff_location']['description'],
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                  Text(
                    "${rideDetails!['price']['currency']}${rideDetails!['price']['amount']}",
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(),
              ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(rideDetails!['publisher_id']),
                subtitle: const Text("Published this ride"),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.directions_car),
                title: Text(rideDetails!['car_id']),
                subtitle: Text(
                  "Capacity: ${rideDetails!['num_passengers']}",
                ),
              ),
              if (rideDetails!['description']?.isNotEmpty ?? false) ...[
                const Divider(),
                const SizedBox(height: 10),
                Text(
                  "Description",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(rideDetails!['description']),
              ],
              if (rideDetails!['intermediate_stops']?.isNotEmpty ?? false) ...[
                const Divider(),
                const SizedBox(height: 10),
                Text(
                  "Stops",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ...rideDetails!['intermediate_stops'].map<Widget>((stop) {
                  return ListTile(
                    leading: const Icon(Icons.location_on),
                    title: Text(stop['description']),
                  );
                }).toList(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
*/

/*
import 'package:flutter/material.dart';

class RideOfferScreen extends StatelessWidget {
  final Map<String, dynamic> rideDetails = {
    "date": "Tuesday, 31 December",
    "time": "11:20 AM",
    "locations": {
      "start": "Baramati, Maharashtra",
      "end": "Pune, Maharashtra",
    },
    "rideDuration": "1h 20min",
    "price": 200,
    "publishedBy": {
      "name": "Tanmay",
    },
    "car": {"model": "MARUTI Swift", "color": "White", "capacity": 2},
    "passengers": [
      {"name": "Atharwa"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ride Offer'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rideDetails["date"],
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        rideDetails["time"],
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        rideDetails["locations"]["start"],
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      const SizedBox(height: 10),
                      const Icon(Icons.arrow_downward),
                      const SizedBox(height: 10),
                      Text(
                        rideDetails["locations"]["end"],
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                  Text(
                    "₹${rideDetails["price"]}",
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(),
              ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(rideDetails["publishedBy"]["name"]),
                subtitle: const Text("Published this ride"),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.directions_car),
                title: Text(rideDetails["car"]["model"]),
                subtitle: Text(
                  "${rideDetails["car"]["color"]}, Capacity: ${rideDetails["car"]["capacity"]}",
                ),
              ),
              const Divider(),
              const SizedBox(height: 20),
              const Text(
                "Passengers",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              ...rideDetails["passengers"].map<Widget>((passenger) {
                return ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.person),
                  ),
                  title: Text(passenger["name"]),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
*/