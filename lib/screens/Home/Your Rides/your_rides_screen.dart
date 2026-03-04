import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:outstation_app/screens/Home/Your%20Rides/booked_ride_detail.dart';
import '../../../services/auth-service.dart';
import 'package:intl/intl.dart';
import 'online_publication.dart';
import 'edit_publish.dart';

class RidePlanScreen extends StatelessWidget {
  final Map<String, dynamic> rideDetails;
  final bool isPublished;

  const RidePlanScreen({super.key, required this.rideDetails, required this.isPublished});

  String _formatDateTime(String? dateStr) {
    if (dateStr == null) return 'N/A';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return dateStr;
    }
  }

  Widget _buildVehicleInfoCard(Map<String, dynamic> rideDetails) {
    final vehicleType = rideDetails['vehicle_type'] as String? ?? 'car';
    final helmetProvided = rideDetails['helmet_provided'] as bool?;
    final requiresExperience = rideDetails['requires_experience'] as bool?;
    final maxLuggageWeight = rideDetails['max_luggage_weight'] as double?;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Vehicle Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  vehicleType == 'bike' ? Icons.two_wheeler : Icons.directions_car,
                  color: Colors.blue,
                ),
                SizedBox(width: 8),
                Text(
                  vehicleType == 'bike' ? 'Motorcycle' : 'Car',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            if (vehicleType == 'bike') ...[
              SizedBox(height: 12),
              if (helmetProvided != null)
                Row(
                  children: [
                    Icon(Icons.safety_divider, color: Colors.blue),
                    SizedBox(width: 8),
                    Text(
                      helmetProvided ? 'Helmet Provided' : 'Bring Your Own Helmet',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              if (requiresExperience != null) ...[
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.verified_user, color: Colors.blue),
                    SizedBox(width: 8),
                    Text(
                      requiresExperience
                          ? 'Riding Experience Required'
                          : 'No Experience Required',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ],
              if (maxLuggageWeight != null) ...[
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.luggage, color: Colors.blue),
                    SizedBox(width: 8),
                    Text(
                      'Max Luggage: ${maxLuggageWeight}kg',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCapacityCard(Map<String, dynamic> rideDetails) {
    final totalBookings = rideDetails['total_bookings'] as int? ?? 0;
    final availableSeats = rideDetails['available_seats'] as int? ?? 0;
    final vehicleType = rideDetails['vehicle_type'] as String? ?? 'car';

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Capacity',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Available Seats',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      availableSeats.toString(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: availableSeats > 0 ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Total Bookings',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      totalBookings.toString(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (vehicleType == 'bike' && availableSeats == 0)
              Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  'This bike ride is fully booked',
                  style: TextStyle(
                    color: Colors.red,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pickupLocation = rideDetails['pickup_location'] as Map<String, dynamic>;
    final dropoffLocation = rideDetails['dropoff_location'] as Map<String, dynamic>;
    final price = rideDetails['price'] as Map<String, dynamic>;
    final intermediateStops = (rideDetails['intermediate_stops'] as List<dynamic>?) ?? [];
    final journeyDate = rideDetails['journey_date'];
    final journeyTime = rideDetails['journey_time'];
    final isCompleted = rideDetails['is_completed'] ?? false;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Ride Details',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Card
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      isPublished 
                          ? (rideDetails['vehicle_type'] == 'bike' ? Icons.two_wheeler : Icons.drive_eta)
                          : Icons.person,
                      color: isPublished ? Colors.blue : Colors.green,
                    ),
                    SizedBox(width: 8),
                    Text(
                      isPublished ? 'Published Ride' : 'Booked Ride',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isPublished ? Colors.blue : Colors.green,
                      ),
                    ),
                    Spacer(),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isCompleted ? Colors.green[100] : Colors.orange[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        isCompleted ? 'Completed' : 'Upcoming',
                        style: TextStyle(
                          color: isCompleted ? Colors.green[700] : Colors.orange[700],
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),

            // Vehicle Information Card
            _buildVehicleInfoCard(rideDetails),
            SizedBox(height: 16),

            // Capacity Card
            _buildCapacityCard(rideDetails),
            SizedBox(height: 16),

            // Locations Card
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Journey Details',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.green),
                        SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Pickup Location',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                pickupLocation['name'] ?? 'N/A',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (intermediateStops.isNotEmpty) ...[
                      SizedBox(height: 16),
                      Text(
                        'Intermediate Stops',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                      ...intermediateStops.map((stop) {
                        final stopData = stop as Map<String, dynamic>;
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              Icon(Icons.more_vert, color: Colors.grey),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  stopData['name'] ?? 'N/A',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.location_off, color: Colors.red),
                        SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Dropoff Location',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                dropoffLocation['name'] ?? 'N/A',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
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

            // Time and Price Card
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Schedule & Pricing',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.calendar_today, color: Colors.blue),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Journey Date',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              _formatDateTime(journeyDate),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.access_time, color: Colors.blue),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Journey Time',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              journeyTime ?? 'N/A',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.payments, color: Colors.blue),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Price',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              '${price['amount']} ${price['currency']}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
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

            if (isPublished) ...[
              SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.visibility, color: Colors.blue),
                      title: Text(
                        'See your publication online',
                        style: TextStyle(color: Colors.blue),
                      ),
                      trailing: Icon(Icons.arrow_forward),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RideOfferScreen(rideId: rideDetails['_id']),
                          ),
                        );
                      },
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.edit, color: Colors.blue),
                      title: Text(
                        'Edit your publication',
                        style: TextStyle(color: Colors.blue),
                      ),
                      trailing: Icon(Icons.arrow_forward),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditRideScreen(
                              routeId: rideDetails['_id'],
                              hasBookings: rideDetails['has_bookings'] ?? false,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class YourRidesScreen extends StatefulWidget {
  const YourRidesScreen({super.key});

  @override
  _YourRidesScreenState createState() => _YourRidesScreenState();
}

class _YourRidesScreenState extends State<YourRidesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Map<String, dynamic>> publishedRides = [];
  List<Map<String, dynamic>> bookedRides = [];
  bool isLoadingPublished = true;
  bool isLoadingBooked = true;
  bool hasErrorPublished = false;
  bool hasErrorBooked = false;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    fetchPublishedRides();
    fetchBookedRides();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

//cancel
  void _navigateToRideDetails(
      BuildContext context, Map<String, dynamic> rideDetails) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RideDetailsScreen(rideDetails: rideDetails),
      ),
    );

    // Refresh the rides list if a ride was cancelled
    if (result == true) {
      fetchBookedRides();
    }
  }

  Future<void> fetchPublishedRides() async {
    try {
      final token = await _authService.getToken();
      if (token == null) throw Exception('No authentication token found');

      final response = await http.get(
          Uri.parse(
              'https://carpoolapp-hw0r.onrender.com/rides/published'),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          });

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          publishedRides = List<Map<String, dynamic>>.from(data);
          isLoadingPublished = false;
        });
      } else {
        throw Exception('Failed to load published rides');
      }
    } catch (e) {
      setState(() {
        hasErrorPublished = true;
        isLoadingPublished = false;
      });
    }
  }

  Future<void> fetchBookedRides() async {
    try {
      final token = await _authService.getToken();
      if (token == null) throw Exception('No authentication token found');

      final response = await http.get(
          Uri.parse(
              'https://carpoolapp-hw0r.onrender.com/rides/booked'),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          });

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          bookedRides = List<Map<String, dynamic>>.from(data);
          isLoadingBooked = false;
        });
      } else {
        throw Exception('Failed to load booked rides');
      }
    } catch (e) {
      setState(() {
        hasErrorBooked = true;
        isLoadingBooked = false;
      });
    }
  }

  Widget _buildPublishedRideCard(Map<String, dynamic> ride) {
    final pickupLocation = ride['pickup_location'] as Map<String, dynamic>;
    final dropoffLocation = ride['dropoff_location'] as Map<String, dynamic>;
    final price = ride['price'] as Map<String, dynamic>;
    final isCompleted = ride['is_completed'] ?? false;
    final journeyDate = DateTime.parse(ride['journey_date']);
    final vehicleType = ride['vehicle_type'] as String? ?? 'car';
    final totalBookings = ride['total_bookings'] as int? ?? 0;
    final availableSeats = ride['available_seats'] as int? ?? 0;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RidePlanScreen(
              rideDetails: ride,
              isPublished: true,
            ),
          ),
        );
      },
      child: Card(
        elevation: 2,
        margin: EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    vehicleType == 'bike' ? Icons.two_wheeler : Icons.drive_eta,
                    color: Colors.blue,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Published ${vehicleType == 'bike' ? 'Bike Ride' : 'Car Ride'}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: isCompleted ? Colors.green[100] : Colors.orange[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      isCompleted ? 'Completed' : 'Upcoming',
                      style: TextStyle(
                        color: isCompleted ? Colors.green[700] : Colors.orange[700],
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              _buildLocationRow(Icons.location_on, pickupLocation['name'], Colors.green),
              SizedBox(height: 8),
              _buildLocationRow(Icons.location_off, dropoffLocation['name'], Colors.red),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat('MMM dd, yyyy').format(journeyDate),
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                      Text(
                        'Bookings: $totalBookings/${totalBookings + availableSeats}',
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${price['amount']} ${price['currency']}',
                      style: TextStyle(
                        color: Colors.blue[700],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /*
  Widget _buildPublishedRideCard(Map<String, dynamic> ride) {
    final pickupLocation = ride['pickup_location'] as Map<String, dynamic>;
    final dropoffLocation = ride['dropoff_location'] as Map<String, dynamic>;
    final price = ride['price'] as Map<String, dynamic>;
    final isCompleted = ride['is_completed'] ?? false;
    final journeyDate = DateTime.parse(ride['journey_date']);
    final journeyTime = ride['journey_time'];
    final String? rideId = ride['_id']?.toString();

    return GestureDetector(
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RidePlanScreen(
              rideDetails: ride,
              isPublished: true,
            ),
          ),
        );

        if (result == true) {
          // Refresh the rides list after successful cancellation
          // fetchBookedRides();
          setState(() {
            // Trigger data refresh logic here
            fetchBookedRides();
          });
        }
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => RidePlanScreen(
        //       rideDetails: ride,
        //       isPublished: true,
        //     ),
        //   ),
        // );
      },
      child: Card(
        elevation: 2,
        margin: EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.drive_eta, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    'Published Ride',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color:
                          isCompleted ? Colors.green[100] : Colors.orange[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      isCompleted ? 'Completed' : 'Upcoming',
                      style: TextStyle(
                        color: isCompleted
                            ? Colors.green[700]
                            : Colors.orange[700],
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              _buildLocationRow(
                  Icons.location_on, pickupLocation['name'], Colors.green),
              SizedBox(height: 8),
              _buildLocationRow(
                  Icons.location_off, dropoffLocation['name'], Colors.red),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    DateFormat('MMM dd, yyyy').format(journeyDate),
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${price['amount']} ${price['currency']}',
                      style: TextStyle(
                        color: Colors.blue[700],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  */

  Widget _buildBookedRideCard(Map<String, dynamic> ride) {
    final pickupLocation = ride['pickup_location'] as Map<String, dynamic>;
    final dropoffLocation = ride['dropoff_location'] as Map<String, dynamic>;
    final price = ride['price'] as Map<String, dynamic>;
    final status = ride['booking_status'] ?? 'pending';
    final journeyDate = DateTime.parse(ride['journey_date']);

    return Card(
      elevation: 2,
      margin: EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.person, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  'Booked Ride',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(status)[0],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status.toUpperCase(),
                    style: TextStyle(
                      color: _getStatusColor(status)[1],
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            _buildLocationRow(
                Icons.location_on, pickupLocation['name'], Colors.green),
            SizedBox(height: 8),
            _buildLocationRow(
                Icons.location_off, dropoffLocation['name'], Colors.red),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('MMM dd, yyyy').format(journeyDate),
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${price['amount']} ${price['currency']}',
                    style: TextStyle(
                      color: Colors.green[700],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Color> _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return [Colors.orange[100]!, Colors.orange[700]!];
      case 'verified':
        return [Colors.green[100]!, Colors.green[700]!];
      case 'completed':
        return [Colors.blue[100]!, Colors.blue[700]!];
      case 'cancelled':
        return [Colors.red[100]!, Colors.red[700]!];
      default:
        return [Colors.grey[100]!, Colors.grey[700]!];
    }
  }

  Widget _buildLocationRow(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.directions_car_outlined,
              size: 100, color: Colors.grey[400]),
          SizedBox(height: 20),
          Text(
            'No rides found',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700]),
          ),
          SizedBox(height: 10),
          Text(
            message,
            style: TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Your Rides',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.blue,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.blue,
          tabs: [
            Tab(text: 'Published'),
            Tab(text: 'Booked'),
          ],
        ),
        centerTitle: true,
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Published Rides Tab
          isLoadingPublished
              ? Center(child: CircularProgressIndicator())
              : hasErrorPublished
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Failed to load published rides',
                              style: TextStyle(color: Colors.red)),
                          ElevatedButton(
                              onPressed: fetchPublishedRides,
                              child: Text('Try Again')),
                        ],
                      ),
                    )
                  : publishedRides.isEmpty
                      ? _buildEmptyState('You haven\'t published any rides yet')
                      : ListView.builder(
                          padding: EdgeInsets.all(16),
                          itemCount: publishedRides.length,
                          itemBuilder: (context, index) =>
                              _buildPublishedRideCard(publishedRides[index]),
                        ),

          // Booked Rides Tab
          isLoadingBooked
              ? Center(child: CircularProgressIndicator())
              : hasErrorBooked
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Failed to load booked rides',
                              style: TextStyle(color: Colors.red)),
                          ElevatedButton(
                              onPressed: fetchBookedRides,
                              child: Text('Try Again')),
                        ],
                      ),
                    )
                  : bookedRides.isEmpty
                      ? _buildEmptyState('You haven\'t booked any rides yet')
                      : ListView.builder(
                          padding: EdgeInsets.all(16),
                          itemCount: bookedRides.length,
                          itemBuilder: (context, index) {
                            final ride = bookedRides[index];
                            return GestureDetector(
                              onTap: () =>
                                  _navigateToRideDetails(context, ride),
                              child: _buildBookedRideCard(ride),
                            );
                          },
                        ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, '/yourrides');
              break;
            case 1:
              Navigator.pushNamed(context, '/home');
              break;
            case 2:
              Navigator.pushNamed(context, '/selectvehicle');
              break;
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Your Rides",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search Ride",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.create),
            label: "Create Ride",
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class YourRidesScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Your rides'),
//         backgroundColor: Colors.blue,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Wed 25 Dec',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//             Card(
//               child: ListTile(
//                 leading: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text('08:00'),
//                     Text('1h20', style: TextStyle(fontSize: 12)),
//                     Text('09:20'),
//                   ],
//                 ),
//                 title: Text('Baramati to Pune'),
//                 onTap: () {
//                   // Navigate to ride details page
//                 },
//               ),
//             ),
//             SizedBox(height: 20),
//             ListTile(
//               title: Text('Archived rides'),
//               trailing: Icon(Icons.arrow_forward),
//               onTap: () {
//                 // Navigate to archived rides page
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// //working code with backend
// import 'package:flutter/material.dart';
// import 'dart:convert'; // For JSON decoding
// import 'package:http/http.dart' as http; // For HTTP requests
// import '../../../services/auth-service.dart';
// import 'package:intl/intl.dart';

// class YourRidesScreen extends StatefulWidget {
//   @override
//   _YourRidesScreenState createState() => _YourRidesScreenState();
// }

// class _YourRidesScreenState extends State<YourRidesScreen> {
//   List<Map<String, dynamic>> rides = [];
//   bool isLoading = true;
//   bool hasError = false;
//   final AuthService _authService = AuthService();

//   @override
//   void initState() {
//     super.initState();
//     fetchRides();
//   }

//   Future<void> fetchRides() async {
//     try {
//       // Get the token from AuthService
//       final token = await _authService.getToken();

//       if (token == null) {
//         throw Exception('No authentication token found');
//       }

//       final response = await http.get(
//           Uri.parse(
//               'http://carpool.d3e6a7ehckd7eqcj.southeastasia.azurecontainer.io/rides/my-rides'),
//           headers: {
//             'Authorization': 'Bearer $token',
//             'Content-Type': 'application/json',
//           });

//       print('Status Code: ${response.statusCode}');
//       print('Response Body: ${response.body}');

//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         setState(() {
//           rides = List<Map<String, dynamic>>.from(data);
//           isLoading = false;
//         });
//       } else {
//         throw Exception(
//             'Failed to load rides. Status code: ${response.statusCode}');
//       }
//     } catch (e) {
//       print('Error fetching rides: $e');
//       setState(() {
//         hasError = true;
//         isLoading = false;
//       });
//     }
//   }

//   String formatDate(String dateStr) {
//     try {
//       final date = DateTime.parse(dateStr);
//       return DateFormat('MMM dd, yyyy').format(date);
//     } catch (e) {
//       return dateStr;
//     }
//   }

//   String formatTime(String timeStr) {
//     try {
//       final time = DateTime.parse(timeStr);
//       return DateFormat('hh:mm a').format(time);
//     } catch (e) {
//       return timeStr;
//     }
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             Icons.directions_car_outlined,
//             size: 100,
//             color: Colors.grey[400],
//           ),
//           SizedBox(height: 20),
//           Text(
//             'No rides yet!',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.grey[700],
//             ),
//           ),
//           SizedBox(height: 10),
//           Text(
//             'Your rides will appear here once you book them.',
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.grey,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRidesList() {
//     return ListView.builder(
//       padding: EdgeInsets.all(16.0),
//       itemCount: rides.length,
//       itemBuilder: (context, index) {
//         final ride = rides[index];
//         final price = ride['price'] as Map<String, dynamic>;
//         final isPublisher = ride['is_publisher'] ?? false;
//         final isCompleted = ride['is_completed'] ?? false;

//         return Card(
//           elevation: 2,
//           margin: EdgeInsets.only(bottom: 12),
//           child: Padding(
//             padding: EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Icon(
//                       isPublisher ? Icons.drive_eta : Icons.person,
//                       color: Colors.blue,
//                     ),
//                     SizedBox(width: 8),
//                     Text(
//                       isPublisher ? 'Driver' : 'Passenger',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: Colors.blue,
//                       ),
//                     ),
//                     Spacer(),
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: isCompleted ? Colors.green[100] : Colors.orange[100],
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Text(
//                         isCompleted ? 'Completed' : 'Upcoming',
//                         style: TextStyle(
//                           color: isCompleted ? Colors.green[700] : Colors.orange[700],
//                           fontSize: 12,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 16),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildLocationRow(
//                             Icons.location_on,
//                             ride['pickup_location_name'] ?? 'N/A',
//                             Colors.green,
//                           ),
//                           SizedBox(height: 8),
//                           _buildLocationRow(
//                             Icons.location_off,
//                             ride['dropoff_location_name'] ?? 'N/A',
//                             Colors.red,
//                           ),
//                         ],
//                       ),
//                     ),
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                       decoration: BoxDecoration(
//                         color: Colors.blue[50],
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Text(
//                         '${price['amount']} ${price['currency']}',
//                         style: TextStyle(
//                           color: Colors.blue[700],
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 12),
//                 Divider(),
//                 SizedBox(height: 8),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       formatDate(ride['journey_date'] ?? ''),
//                       style: TextStyle(
//                         color: Colors.grey[600],
//                         fontSize: 14,
//                       ),
//                     ),
//                     Text(
//                       formatTime(ride['journey_time'] ?? ''),
//                       style: TextStyle(
//                         color: Colors.grey[600],
//                         fontSize: 14,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildLocationRow(IconData icon, String text, Color color) {
//     return Row(
//       children: [
//         Icon(icon, color: color, size: 20),
//         SizedBox(width: 8),
//         Expanded(
//           child: Text(
//             text,
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w500,
//             ),
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Your Rides',
//           style: TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: isLoading
//           ? Center(child: CircularProgressIndicator())
//           : hasError
//               ? Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         'Failed to load rides.',
//                         style: TextStyle(color: Colors.red, fontSize: 16),
//                       ),
//                       SizedBox(height: 16),
//                       ElevatedButton(
//                         onPressed: fetchRides,
//                         child: Text('Try Again'),
//                       ),
//                     ],
//                   ),
//                 )
//               : rides.isEmpty
//                   ? _buildEmptyState()
//                   : _buildRidesList(),
//     );
//   }

// }

//


/*
import 'package:flutter/material.dart';
import 'dart:convert'; // For JSON decoding
import 'package:http/http.dart' as http; // For HTTP requests
import '../../../services/auth-service.dart';
import 'package:intl/intl.dart';

class YourRidesScreen extends StatefulWidget {
  @override
  _YourRidesScreenState createState() => _YourRidesScreenState();
}

class _YourRidesScreenState extends State<YourRidesScreen> {
  List<Map<String, dynamic>> rides = [];
  bool isLoading = true;
  bool hasError = false;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    fetchRides();
  }

  Future<void> fetchRides() async {
    try {
      final token = await _authService.getToken();

      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
          Uri.parse(
              'http://carpool.d3e6a7ehckd7eqcj.southeastasia.azurecontainer.io/rides/published'),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          });

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          rides = List<Map<String, dynamic>>.from(data);
          isLoading = false;
        });
      } else {
        throw Exception(
            'Failed to load rides. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching rides: $e');
      setState(() {
        hasError = true;
        isLoading = false;
      });
    }
  }

  String formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return dateStr;
    }
  }

  String formatTime(String timeStr) {
    try {
      final time = DateTime.parse(timeStr);
      return DateFormat('hh:mm a').format(time);
    } catch (e) {
      return timeStr;
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.directions_car_outlined,
            size: 100,
            color: Colors.grey[400],
          ),
          SizedBox(height: 20),
          Text(
            'No rides yet!',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Your rides will appear here once you book them.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRidesList() {
    return ListView.builder(
      padding: EdgeInsets.all(16.0),
      itemCount: rides.length,
      itemBuilder: (context, index) {
        final ride = rides[index];
        final price = ride['price'] as Map<String, dynamic>;
        final isPublisher = ride['is_publisher'] ?? false;
        final isCompleted = ride['is_completed'] ?? false;

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RidePlanScreen(rideDetails: ride),
              ),
            );
          },
          child: Card(
            elevation: 2,
            margin: EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        isPublisher ? Icons.drive_eta : Icons.person,
                        color: Colors.blue,
                      ),
                      SizedBox(width: 8),
                      Text(
                        isPublisher ? 'Driver' : 'Passenger',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      Spacer(),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isCompleted
                              ? Colors.green[100]
                              : Colors.orange[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          isCompleted ? 'Completed' : 'Upcoming',
                          style: TextStyle(
                            color: isCompleted
                                ? Colors.green[700]
                                : Colors.orange[700],
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLocationRow(
                              Icons.location_on,
                              ride['pickup_location_name'] ?? 'N/A',
                              Colors.green,
                            ),
                            SizedBox(height: 8),
                            _buildLocationRow(
                              Icons.location_off,
                              ride['dropoff_location_name'] ?? 'N/A',
                              Colors.red,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${price['amount']} ${price['currency']}',
                          style: TextStyle(
                            color: Colors.blue[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Divider(),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formatDate(ride['journey_date'] ?? ''),
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        formatTime(ride['journey_time'] ?? ''),
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLocationRow(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Your Rides',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : hasError
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Failed to load rides.',
                        style: TextStyle(color: Colors.red, fontSize: 16),
                      ),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: fetchRides,
                        child: Text('Try Again'),
                      ),
                    ],
                  ),
                )
              : rides.isEmpty
                  ? _buildEmptyState()
                  : _buildRidesList(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, '/yourrides');
              break;
            case 1:
              Navigator.pushNamed(context, '/home');
              break;
            case 2:
              Navigator.pushNamed(context, '/selectvehicle');
              break;
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Your Rides",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search Ride",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.create),
            label: "Create Ride",
          ),
        ],
      ),
    );
  }
}

// Detailed RidePlanScreen
class RidePlanScreen extends StatelessWidget {
  final Map<String, dynamic> rideDetails;

  RidePlanScreen({required this.rideDetails});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ride Plan'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pickup Location:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 5),
            Text(rideDetails['pickup_location_name'] ?? 'N/A'),
            SizedBox(height: 15),
            Text(
              'Dropoff Location:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 5),
            Text(rideDetails['dropoff_location_name'] ?? 'N/A'),
            SizedBox(height: 15),
            Text(
              'Journey Date:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 5),
            Text(rideDetails['journey_date'] ?? 'N/A'),
            SizedBox(height: 15),
            Text(
              'Journey Time:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 5),
            Text(rideDetails['journey_time'] ?? 'N/A'),
            SizedBox(height: 15),
            Text(
              'Price:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 5),
            Text(
              '${rideDetails['price']['amount']} ${rideDetails['price']['currency']}',
            ),
            SizedBox(height: 15),
            Text(
              'Status:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 5),
            Text(
                rideDetails['is_completed'] == true ? 'Completed' : 'Upcoming'),

            // "See Your Publication Online" Button
            ListTile(
              title: Text(
                'See your publication online',
                style: TextStyle(color: Colors.blue),
              ),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.pushNamed(context, '/online_publication');
              },
            ),

            // "Edit Your Publication" Button
            ListTile(
              title: Text(
                'Edit your publication',
                style: TextStyle(color: Colors.blue),
              ),
              trailing: Icon(Icons.edit),
              onTap: () {
                Navigator.pushNamed(context, '/edit_publish');
              },
            ),
          ],
        ),
      ),
    );
  }
}
*/