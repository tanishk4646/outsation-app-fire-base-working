import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../../../services/auth-service.dart';
import 'drop_screen.dart';
import 'package:intl/intl.dart';
import 'package:geocoding/geocoding.dart';

class RoutePublishingCoordinator {
  static final RoutePublishingCoordinator _instance =
      RoutePublishingCoordinator._internal();
  factory RoutePublishingCoordinator() => _instance;
  RoutePublishingCoordinator._internal();

  final AuthService _authService = AuthService();

  // Store route data throughout the flow
  final Map<String, dynamic> _routeData = {};

  // Add getter for accessing route data
  Map<String, dynamic> get currentRouteData => Map.from(_routeData);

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

  // Start the publishing flow
  void startPublishing(
      BuildContext context, Map<String, dynamic> selectedVehicle) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PublishRideScreen(selectedVehicle: selectedVehicle),
        settings: RouteSettings(arguments: _routeData),
      ),
    );
  }

  // Update route data after location selection
  void updateCarVehicle({
    required Map<String, dynamic> vehicle,
  }) {
    _routeData['isCar'] = true;
    _routeData['car_id'] = vehicle['_id'];
    _routeData['selected_vehicle'] = vehicle;
  }

  Future<void> updateLocationData(
      {required LatLng pickupLocation,
      required String pickupDescription,
      required LatLng dropoffLocation,
      required String dropoffDescription,
      required List<Map<String, dynamic>> intermediateStops,
      required double distance}) async {
    // Wait for pickup and dropoff place names
    String pickupName =
        await getPlaceName(pickupLocation.latitude, pickupLocation.longitude);
    String dropoffName =
        await getPlaceName(dropoffLocation.latitude, dropoffLocation.longitude);

    // Process intermediate stops
    List<Map<String, dynamic>> processedStops = [];
    for (var stop in intermediateStops) {
      String stopName = await getPlaceName(
          stop['latitude'] as double, stop['longitude'] as double);
      processedStops.add({
        'name': stopName,
        'latitude': stop['latitude'],
        'longitude': stop['longitude'],
        'description': stop['description']
      });
    }

    _routeData['pickup_location'] = pickupLocation;
    _routeData['pickup_name'] =
        pickupName.isNotEmpty ? pickupName : pickupDescription;
    _routeData['dropoff_location'] = dropoffLocation;
    _routeData['dropoff_name'] =
        dropoffName.isNotEmpty ? dropoffName : dropoffDescription;
    _routeData['intermediate_stops'] = processedStops;
    _routeData['distance'] = distance;
  }

  double getDistance() {
    return _routeData['distance'];
  }

  // Update date and time
  void updateDateTime({
    required DateTime journeyDate,
    required DateTime journeyTime,
  }) {
    _routeData['journey_date'] = DateFormat('yyyy-MM-dd').format(journeyDate);
    _routeData['journey_time'] = DateFormat('HH:mm:ss').format(journeyTime);
  }

  // Update passenger count
  void updatePassengerCount({
    required int passengerCount,
    required bool comfortMode,
  }) {
    _routeData['passenger_count'] = passengerCount;
    _routeData['comfort_mode'] = comfortMode;
  }

  // Update quick booking preference
  void updateQuickBooking({
    required bool enabled,
  }) {
    _routeData['quick_booking_enabled'] = enabled;
  }

  // Update price
  void updatePrice({
    required double amount,
    String currency = 'INR',
  }) {
    _routeData['price'] = amount;
    _routeData['currency'] = currency;
  }

  // Update return journey preference
  void updateReturnJourney({
    required bool hasReturnJourney,
  }) {
    _routeData['has_return_journey'] = hasReturnJourney;
  }

  bool hasReturnJourney() {
    return _routeData['has_return_journey'];
  }

  // Final publish method
  Future<bool> publishRoute({
    required String description,
    required BuildContext context,
  }) async {
    try {
      final result = await _authService.publishRoute(
        isCar: _routeData['isCar'],
        name:
            "Route from ${_routeData['pickup_name']} to ${_routeData['dropoff_name']}",
        pickupLocation: _routeData['pickup_location'],
        pickupDescription: _routeData['pickup_name'],
        dropoffLocation: _routeData['dropoff_location'],
        dropoffDescription: _routeData['dropoff_name'],
        intermediateStops: _routeData['intermediate_stops'] ?? [],
        numPassengers: _routeData['passenger_count'] ?? 4,
        carId: _routeData['car_id'] ?? "default-car-id",
        journeyDate: _routeData['journey_date'],
        journeyTime: _routeData['journey_time'],
        amount: _routeData['price'].toDouble(),
        currency: _routeData['currency'] ?? "INR",
        quickBookingEnabled: _routeData['quick_booking_enabled'] ?? false,
        description: description,
      );

      if (result != null) {
        // Clear the route data after successful publish
        if(!hasReturnJourney())
        {
          _routeData.clear();
        }
        return true;
      }
      return false;
    } catch (e) {
      print('Error publishing route: $e');
      return false;
    }
  }

  Future<void> updateReturnLocationData(
      {required LatLng pickupLocation,
      required String pickupDescription,
      required LatLng dropoffLocation,
      required String dropoffDescription,
      required List<Map<String, dynamic>> intermediateStops,
      required double distance}) async {
    // Wait for pickup and dropoff place names
    String pickupName =
        await getPlaceName(pickupLocation.latitude, pickupLocation.longitude);
    String dropoffName =
        await getPlaceName(dropoffLocation.latitude, dropoffLocation.longitude);

    // Process intermediate stops
    List<Map<String, dynamic>> processedStops = [];
    for (var stop in intermediateStops) {
      String stopName = await getPlaceName(
          stop['latitude'] as double, stop['longitude'] as double);
      processedStops.add({
        'name': stopName,
        'latitude': stop['latitude'],
        'longitude': stop['longitude'],
        'description': stop['description']
      });
    }

    _routeData['return_pickup_location'] = pickupLocation;
    _routeData['return_pickup_name'] =
        pickupName.isNotEmpty ? pickupName : pickupDescription;
    _routeData['return_dropoff_location'] = dropoffLocation;
    _routeData['return_dropoff_name'] =
        dropoffName.isNotEmpty ? dropoffName : dropoffDescription;
    _routeData['return_intermediate_stops'] = processedStops;
    _routeData['return_distance'] = distance;
  }

  void updateReturnDateTime({
    required DateTime journeyDate,
    required DateTime journeyTime,
  }) {
    _routeData['return_journey_date'] =
        DateFormat('yyyy-MM-dd').format(journeyDate);
    _routeData['return_journey_time'] =
        DateFormat('HH:mm:ss').format(journeyTime);
  }

  void updateReturnPrice({
    required double amount,
    String currency = 'INR',
  }) {
    _routeData['return_price'] = amount;
    _routeData['return_currency'] = currency;
  }

  Future<bool> publishReturnRoute({
    required BuildContext context,
    required String description,
  }) async {
    try {
      final result = await _authService.publishRoute(
        isCar: _routeData['isCar'],
        name:
            "Return Route from ${_routeData['return_dropoff_name']} to ${_routeData['return_pickup_name']}",
        pickupLocation: _routeData['return_pickup_location'],
        pickupDescription: _routeData['return_pickup_name'],
        dropoffLocation: _routeData['return_dropoff_location'],
        dropoffDescription: _routeData['return_dropoff_name'],
        intermediateStops: _routeData['return_intermediate_stops'] ?? [],
        numPassengers: _routeData['passenger_count'] ?? 4,
        carId: _routeData['car_id'] ?? "default-car-id",
        journeyDate: _routeData['return_journey_date'],
        journeyTime: _routeData['return_journey_time'],
        amount: _routeData['return_price'].toDouble(),
        currency: _routeData['return_currency'] ?? "INR",
        quickBookingEnabled: _routeData['quick_booking_enabled'] ?? false,
        description: description,
      );

      if (result != null) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error publishing return route: $e');
      return false;
    }
  }

  /*
  Future<bool> publishReturnRoute({
    required BuildContext context,
    required String description,
  }) async {
    try {
      final result = await _authService.publishRoute(
        name:
            "Return Route from ${_routeData['return_dropoff_name']} to ${_routeData['return_pickup_name']}",
        pickupLocation: _routeData['return_pickup_location'],
        pickupDescription: _routeData['return_pickup_name'],
        dropoffLocation: _routeData['return_dropoff_location'],
        dropoffDescription: _routeData['return_dropoff_name'],
        intermediateStops: _routeData['return_intermediate_stops'] ?? [],
        numPassengers: _routeData['passenger_count'] ?? 4,
        carId: _routeData['car_id'] ?? "default-car-id",
        journeyDate: _routeData['return_journey_date'],
        journeyTime: _routeData['return_journey_time'],
        amount: _routeData['return_price'].toDouble(),
        currency: _routeData['return_currency'] ?? "INR",
        quickBookingEnabled: _routeData['quick_booking_enabled'] ?? false,
        description: description,
      );

      if (result != null) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error publishing return route: $e');
      return false;
    }
  }

  // Get current route data
  Map<String, dynamic> get currentRouteData => Map.from(_routeData);

  // Clear route data
  void clearRouteData() {
    _routeData.clear();
  }
  */
}
