import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'profile_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:latlong2/latlong.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // Use Flutter Secure Storage for secure token storage
  final _storage = const FlutterSecureStorage();
  static const _tokenKey = 'jwt_token';

  // Save JWT token securely
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  // Retrieve JWT token
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  // Delete JWT token
  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    String? token = await getToken();
    return token != null && !_isTokenExpired(token);
  }

// Inside AuthService class in auth-service.dart
  Future<bool> signup({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String dateOfBirth,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('https://carpoolapp-hw0r.onrender.com/users/signup'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'first_name': firstName,
          'last_name': lastName,
          'email': email,
          'phone_number': phoneNumber,
          'date_of_birth': dateOfBirth,
          'password': password,
        }),
      );

      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        return true; // Successful signup
      } else {
        // Log error response for further debugging
        final responseBody = jsonDecode(response.body);
        print("Error Message: ${responseBody['message'] ?? 'Unknown error'}");
        return false;
      }
    } catch (e) {
      print('Signup error: $e');
      return false;
    }
  }

  Future<UserProfile?> getProfile() async {
    try {
      // Get the current token
      final token = await getToken();
      if (token == null) return null;

      final response = await http.get(
        Uri.parse('https://carpoolapp-hw0r.onrender.com/users/profile'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      print(response.statusCode);

      if (response.statusCode == 200) {
        // Testing purpose
        // print("=====================");
        // print(response.body);
        // print("=======================");
        final responseBody = jsonDecode(response.body);
        // print(responseBody);
        // print("=======================");
        final profile = UserProfile.fromJson(responseBody);
        // print(profile);
        // print("=======================");
        // Save the user's first name or full name to SharedPreferences
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString(
            'username', '${profile.firstName} ${profile.lastName}'.trim());
        await prefs.setString('email', profile.email);

        return profile;
      }
      return null;
    } catch (e) {
      print('Profile fetch error: $e');
      return null;
    }
  }

  // Login method to authenticate user and get JWT token
  Future<bool> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('https://carpoolapp-hw0r.onrender.com/users/login'),
        body: {
          'username': email, // Sending email as the username/identifier
          'password': password // Sending password
        },
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );
      // print("----------------------------------------------------------------------------------------------");
      // print(response.statusCode);
      // print(response.body);

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final token = responseBody['access_token'];

        if (token != null) {
          try {
            await saveToken(token);

            // remove below line
            // return true;

            final profile = await getProfile();
            print(profile);
            return profile != null;
          } catch (e) {
            print('Error saving token: $e');
          }
        }
      }
      return false;
    } catch (e) {
      print('Login error: $e');
      return false;
    }
  }

  // Modify logout to clear saved user info
  Future<void> logout() async {
    await deleteToken();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
    await prefs.remove('email');
  }

  Future<bool> updateProfile({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? profilePicture,
    String? bio,
    Map<String, dynamic>? additionalMetadata,
  }) async {
    try {
      // Retrieve the JWT token
      final token = await getToken();
      if (token == null) throw Exception('User not authenticated.');

      // Create a request body with only the non-null fields
      final Map<String, dynamic> requestBody = {};
      if (firstName != null) requestBody['first_name'] = firstName;
      if (lastName != null) requestBody['last_name'] = lastName;
      if (phoneNumber != null) requestBody['phone_number'] = phoneNumber;
      if (profilePicture != null) {
        requestBody['profile_picture'] = profilePicture;
      }
      if (bio != null) requestBody['bio'] = bio;
      if (additionalMetadata != null) {
        requestBody['additional_metadata'] = additionalMetadata;
      }

      final response = await http.put(
        Uri.parse(
            'https://carpoolapp-hw0r.onrender.com/users/profile'), // Replace with your API endpoint
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        // Successfully updated
        print('Profile updated: ${response.body}');

        final updatedProfile = jsonDecode(response.body);
        // Update SharedPreferences with the new profile data
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString(
            'username',
            '${updatedProfile['first_name']} ${updatedProfile['last_name']}'
                .trim());
        await prefs.setString('email', updatedProfile['email']);

        return true;
      } else {
        // Log error response for debugging
        print('Update profile error: ${response.statusCode}, ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error updating profile: $e');
      return false;
    }
  }

  // JWT Token validation (basic implementation)
  bool _isTokenExpired(String token) {
    try {
      // Decode the JWT token to check expiration
      final parts = token.split('.');
      if (parts.length != 3) return true;

      // Decode the payload
      final payload = json
          .decode(utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))));

      // Check token expiration
      final exp = payload['exp'];
      if (exp == null) return true;

      return DateTime.now().millisecondsSinceEpoch >= exp * 1000;
    } catch (e) {
      return true;
    }
  }

  // Optional: Refresh token method if your backend supports it
  Future<String?> refreshToken() async {
    try {
      final currentToken = await getToken();
      if (currentToken == null) return null;

      final response = await http.post(
        Uri.parse('https://your-backend-url.com/refresh-token'),
        headers: {
          'Authorization': 'Bearer $currentToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final newToken = jsonDecode(response.body)['token'];
        await saveToken(newToken);
        return newToken;
      }
      return null;
    } catch (e) {
      print('Token refresh error: $e');
      return null;
    }
  }

  Future<Map<String, dynamic>?> addCar(Map<String, dynamic> carData) async {
    try {
      final token = await getToken();
      if (token == null) {
        print('No token found!');
        return null;
      }

      final response = await http.post(
        Uri.parse(
            'https://carpoolapp-hw0r.onrender.com/cars/'), // Replace with actual endpoint
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(carData),
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        print('Car added successfully: $responseBody');
        return responseBody;
      } else {
        print('Failed to add car: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error adding car: $e');
      return null;
    }
  }

  Future<List<Map<String, dynamic>>?> fetchUserCars() async {
    try {
      final token = await getToken();
      if (token == null) {
        print('No token found!');
        return null;
      }

      final response = await http.get(
        Uri.parse(
            'https://carpoolapp-hw0r.onrender.com/cars/'), // Replace with your endpoint
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> responseBody = jsonDecode(response.body);
        print('Fetched user cars: $responseBody');
        return responseBody.map((car) => car as Map<String, dynamic>).toList();
      } else {
        print('Failed to fetch cars: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error fetching cars: $e');
      return null;
    }
  }

  Future<List<Map<String, dynamic>>?> getCars() async {
    try {
      final token = await getToken();
      if (token == null) {
        print('No token found!');
        return null;
      }

      final response = await http.get(
        Uri.parse('https://carpoolapp-hw0r.onrender.com/cars/'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> responseBody = jsonDecode(response.body);
        return responseBody
            .map((car) => Map<String, dynamic>.from(car))
            .toList();
      } else {
        print('Failed to fetch cars: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error fetching cars: $e');
      return null;
    }
  }

  Future<Map<String, dynamic>?> publishRoute({
    required bool isCar,
    required String name,
    required LatLng pickupLocation,
    required String pickupDescription,
    required LatLng dropoffLocation,
    required String dropoffDescription,
    required List<Map<String, dynamic>> intermediateStops,
    required int numPassengers,
    required String carId,
    required String journeyDate,
    required String journeyTime,
    required double amount,
    required String currency,
    required bool quickBookingEnabled,
    required String description,
  }) async {
    try {
      final token = await getToken();
      if (token == null) {
        print('No token found!');
        return null;
      }
      String vehicle;
      if (isCar) {
        vehicle = 'car';
      } else {
        vehicle = 'bike'; 
      }

      final requestBody = {
        "pickup_location": {
          "name": pickupDescription, // Use pickup description as name
          "latitude": pickupLocation.latitude,
          "longitude": pickupLocation.longitude,
          "description": pickupDescription
        },
        "dropoff_location": {
          "name": dropoffDescription, // Use dropoff description as name
          "latitude": dropoffLocation.latitude,
          "longitude": dropoffLocation.longitude,
          "description": dropoffDescription
        },
        "vehicle_type": vehicle,
        "intermediate_stops": intermediateStops,
        "num_passengers": numPassengers,
        "vehicle_id": carId,
        "journey_date": journeyDate,
        "journey_time": journeyTime,
        "price": {"amount": amount, "currency": currency},
        "quick_booking_enabled": quickBookingEnabled,
        "description": description,
        "is_completed": false
      };
      print(
          "----------------------=====================-------------------------");
      print(requestBody);

      final response = await http.post(
        Uri.parse(
          'https://carpoolapp-hw0r.onrender.com/publisher/publish',
        ),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        print('Route published successfully: $responseBody');
        return responseBody;
      } else {
        print('Failed to publish route: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error publishing route: $e');
      return null;
    }
  }

  // Update car details
  Future<Map<String, dynamic>?> updateCar(
      String carId, Map<String, dynamic> carData) async {
    try {
      final token = await getToken();
      if (token == null) {
        throw Exception('User not authenticated.');
      }

      final url = 'https://carpoolapp-hw0r.onrender.com/cars/$carId';
      print('Updating car at: $url with data: $carData');

      final response = await http.put(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(carData),
      );

      print('Response Status: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception(
            'Failed to update car. Status code: ${response.statusCode}, Body: ${response.body}');
      }
    } catch (e) {
      print('Error updating car: $e');
      return null;
    }
  }

// Delete car
  Future<bool> deleteCar(String carId) async {
    try {
      final token = await getToken();
      if (token == null) {
        print('No token found!');
        return false;
      }

      final response = await http.delete(
        Uri.parse('https://carpoolapp-hw0r.onrender.com/cars/$carId'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        print('Car deleted successfully');
        return true;
      } else {
        print('Failed to delete car: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error deleting car: $e');
      return false;
    }
  }

  Future<Map<String, dynamic>?> bookRide({
    required String routeId,
    required int numPassengers,
    String? specialInstructions,
  }) async {
    try {
      final token = await getToken();
      if (token == null) {
        print('No token found!');
        return null;
      }

      final requestBody = {
        "route_id": routeId,
        "num_passengers": numPassengers,
        "special_instructions": specialInstructions ?? "",
      };

      final response = await http.post(
        Uri.parse(
          'https://carpoolapp-hw0r.onrender.com/booking/book',
        ),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        print('Ride booked successfully: $responseBody');
        return responseBody;
      } else {
        print('Failed to book ride: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error booking ride: $e');
      return null;
    }
  }

  //booked cancel
  Future<bool> cancelBookedRide(String bookingId) async {
    try {
      final token = await getToken();
      print('Token: $token');
      if (token == null) {
        print('No token found!');
        return false;
      }

      final url =
          'https://carpoolapp-hw0r.onrender.com/booking/cancel-booking/$bookingId';
      print('Cancelling booking with ID: $bookingId at $url');

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        print('Booking cancelled successfully');
        return true;
      } else if (response.statusCode == 401) {
        print('Unauthorized. Token might be invalid or expired.');
        return false;
      } else {
        print('Failed to cancel booking: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error cancelling booking: $e');
      return false;
    }
  }

  Future<Map<String, dynamic>?> getRideDetails(String rideId) async {
    try {
      final token = await getToken();
      if (token == null) {
        print('No token found!');
        return null;
      }

      final response = await http.get(
        Uri.parse('https://carpoolapp-hw0r.onrender.com/rides/$rideId'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        return responseBody;
      } else {
        print('Failed to fetch ride details: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error fetching ride details: $e');
      return null;
    }
  }

  // add two wheeler
  Future<Map<String, dynamic>?> addTwoWheeler(
      Map<String, dynamic> twoWheelerData) async {
    try {
      final token = await getToken();
      if (token == null) {
        print('No token found!');
        return null;
      }

      print("--------------------------------------------------------");

      final response = await http.post(
        Uri.parse(
            'https://carpoolapp-hw0r.onrender.com/bikes/'), // Replace with the actual endpoint
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(twoWheelerData),
      );
      print(response.body);
      print(response.statusCode);

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        print('Two-wheeler added successfully: $responseBody');
        return responseBody;
      } else {
        print('Failed to add two-wheeler: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error adding two-wheeler: $e');
      return null;
    }
  }

  Future<List<Map<String, dynamic>>?> fetchUserBikes() async {
    try {
      final token = await getToken();
      if (token == null) {
        print('No token found!');
        return null;
      }

      final response = await http.get(
        Uri.parse('https://carpoolapp-hw0r.onrender.com/bikes/'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> responseBody = jsonDecode(response.body);
        print('Fetched user bikes: $responseBody');
        return responseBody
            .map((bike) => bike as Map<String, dynamic>)
            .toList();
      } else {
        print('Failed to fetch bikes: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error fetching bikes: $e');
      return null;
    }
  }

  Future<bool> deleteBike(String bikeId) async {
    try {
      final token = await getToken();
      if (token == null) {
        print('No token found!');
        return false;
      }

      final response = await http.delete(
        Uri.parse('https://carpoolapp-hw0r.onrender.com/bikes/$bikeId'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        print('Bike deleted successfully');
        return true;
      } else {
        print('Failed to delete bike: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error deleting bike: $e');
      return false;
    }
  }
}
