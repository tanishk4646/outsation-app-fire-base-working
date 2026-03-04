
// // Updated profile_screen.dart
// import 'package:flutter/material.dart';
// import '../../../services/auth-service.dart';
// import '../../../../services/profile_model.dart';
// import 'dart:convert';
// import '../Profile/AddCar/add_car_screen.dart';

// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});

//   @override
//   _ProfileScreenState createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen> {
//   late Future<UserProfile?> _profileFuture;
//   late Future<List<Map<String, dynamic>>?> _carsFuture;

//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }

//   void _loadData() {
//     _profileFuture = AuthService().getProfile();
//     _carsFuture = AuthService().fetchUserCars();
//   }

//   void _refreshCars() {
//     setState(() {
//       _carsFuture = AuthService().fetchUserCars();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Profile"),
//         centerTitle: true,
//       ),
//       body: FutureBuilder<UserProfile?>(
//         future: _profileFuture,
//         builder: (context, profileSnapshot) {
//           if (profileSnapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (profileSnapshot.hasError || profileSnapshot.data == null) {
//             return const Center(child: Text("Failed to load profile."));
//           }

//           final user = profileSnapshot.data!;

//           return SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Profile Header
//                   Row(
//                     children: [
//                       CircleAvatar(
//                         radius: 40,
//                         backgroundImage: user.profilePicture != null
//                             ? NetworkImage(user.profilePicture!)
//                             : const AssetImage('assets/default_user.png')
//                                 as ImageProvider,
//                       ),
//                       const SizedBox(width: 20),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             '${user.firstName} ${user.lastName}',
//                             style: const TextStyle(
//                                 fontSize: 20, fontWeight: FontWeight.bold),
//                           ),
//                           Text(
//                             user.email,
//                             style: const TextStyle(color: Colors.grey),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   const Divider(),

//                   // Vehicles Section
//                   FutureBuilder<List<Map<String, dynamic>>?>(
//                     future: _carsFuture,
//                     builder: (context, carsSnapshot) {
//                       if (carsSnapshot.connectionState ==
//                           ConnectionState.waiting) {
//                         return const Center(child: CircularProgressIndicator());
//                       }

//                       if (carsSnapshot.hasError ||
//                           carsSnapshot.data == null ||
//                           carsSnapshot.data!.isEmpty) {
//                         return ListTile(
//                           leading: const Icon(Icons.add_circle_outline),
//                           title: const Text('Add Vehicle'),
//                           onTap: () async {
//                             final newVehicle = await Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => const AddCarScreen(),
//                               ),
//                             );
//                             if (newVehicle != null) {
//                               _refreshCars();
//                             }
//                           },
//                         );
//                       }

//                       final cars = carsSnapshot.data!;

//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             'Vehicles',
//                             style: TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold),
//                           ),
//                           ListTile(
//                             leading: const Icon(Icons.add_circle_outline),
//                             title: const Text('Add Vehicle'),
//                             onTap: () async {
//                               final newVehicle = await Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => const AddCarScreen(),
//                                 ),
//                               );
//                               if (newVehicle != null) {
//                                 _refreshCars();
//                               }
//                             },
//                           ),
//                           ...cars.map((car) => Card(
//                                 margin: const EdgeInsets.symmetric(vertical: 8.0),
//                                 child: ListTile(
//                                   leading: car['img'] != null
//                                       ? Image.memory(
//                                           base64Decode(car['img']),
//                                           width: 50,
//                                           height: 50,
//                                           fit: BoxFit.cover,
//                                         )
//                                       : const Icon(Icons.directions_car),
//                                   title: Text(car['vehicle_model']),
//                                   subtitle: Text(
//                                       'Seats: ${car['num_seats']}, Features: ${car['features']}'),
//                                   trailing: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       IconButton(
//                                         icon: const Icon(Icons.edit, color: Colors.blue),
//                                         onPressed: () async {
//                                           final updatedCar = await Navigator.push(
//                                             context,
//                                             MaterialPageRoute(
//                                               builder: (context) => AddCarScreen(
//                                                 carData: car,
//                                               ),
//                                             ),
//                                           );
//                                           if (updatedCar != null) {
//                                             ScaffoldMessenger.of(context).showSnackBar(
//                                               const SnackBar(
//                                                   content: Text(
//                                                       'Car details updated successfully.')),
//                                             );
//                                             _refreshCars();
//                                           }
//                                         },
//                                       ),
//                                       IconButton(
//                                         icon: const Icon(Icons.delete, color: Colors.red),
//                                         onPressed: () async {
//                                           final confirm = await showDialog<bool>(
//                                             context: context,
//                                             builder: (ctx) => AlertDialog(
//                                               title: const Text('Delete Car'),
//                                               content: const Text(
//                                                   'Are you sure you want to delete this car?'),
//                                               actions: [
//                                                 TextButton(
//                                                   child: const Text('Cancel'),
//                                                   onPressed: () => Navigator.of(ctx).pop(false),
//                                                 ),
//                                                 TextButton(
//                                                   child: const Text('OK'),
//                                                   onPressed: () => Navigator.of(ctx).pop(true),
//                                                 ),
//                                               ],
//                                             ),
//                                           );

//                                           if (confirm == true) {
//                                             final success =
//                                                 await AuthService().deleteCar(car['_id']);
//                                             if (success) {
//                                               _refreshCars();
//                                             } else {
//                                               ScaffoldMessenger.of(context).showSnackBar(
//                                                 const SnackBar(
//                                                     content:
//                                                         Text('Failed to delete car.')),
//                                               );
//                                             }
//                                           }
//                                         },
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               )),
//                         ],
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


// Updated profile_screen.dart
import 'package:flutter/material.dart';
import '../../../services/auth-service.dart';
import '../../../../services/profile_model.dart';
import 'dart:convert';
import '../Profile/AddCar/add_car_screen.dart';
import 'AddCar/add_two_wheeler_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<UserProfile?> _profileFuture;
  late Future<List<Map<String, dynamic>>?> _carsFuture;
  late Future<List<Map<String, dynamic>>?> _bikesFuture;  // Added for bikes

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    _profileFuture = AuthService().getProfile();
    _carsFuture = AuthService().fetchUserCars();
    _bikesFuture = AuthService().fetchUserBikes();  // Added for bikes
  }

  void _refreshVehicles() {
    setState(() {
      _carsFuture = AuthService().fetchUserCars();
      _bikesFuture = AuthService().fetchUserBikes();  // Added for bikes
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text("Profile"),
        centerTitle: true,
      ),
      body: FutureBuilder<UserProfile?>(
        future: _profileFuture,
        builder: (context, profileSnapshot) {
          if (profileSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (profileSnapshot.hasError || profileSnapshot.data == null) {
            return const Center(child: Text("Failed to load profile."));
          }

          final user = profileSnapshot.data!;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Header (unchanged)
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: user.profilePicture != null
                            ? NetworkImage(user.profilePicture!)
                            : const AssetImage('assets/default_user.png') as ImageProvider,
                      ),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${user.firstName} ${user.lastName}',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            user.email,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      Spacer(),
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () {
                          Navigator.pushNamed(context, '/userprofile');
                        },
                      ),
                    ],
                  ),
                  const Divider(),

                  // Verify Profile Section (unchanged)
                  Text(
                    'Verify your profile',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  ListTile(
                    leading: Icon(Icons.add_circle_outline),
                    title: Text('Verify your Govt. ID'),
                    onTap: () {
                      Navigator.pushNamed(context, '/govtid');
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.add_circle_outline),
                    title: Text('Confirm email: ${user.email}'),
                    onTap: () {
                      // Trigger email confirmation
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green),
                    title: Text('Mobile No.'),
                    subtitle: Text(user.phoneNumber ?? 'Not provided'),
                  ),
                  Divider(),

                  // About You Section (unchanged)
                  Text(
                    'About You',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text(user.bio?.isNotEmpty == true ? user.bio! : 'Add a mini bio'),
                    onTap: () {
                      // Navigate to bio editing
                    },
                  ),
                  Divider(),

                  // Cars Section
                  FutureBuilder<List<Map<String, dynamic>>?>(
                    future: _carsFuture,
                    builder: (context, carsSnapshot) {
                      if (carsSnapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Cars',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          ListTile(
                            leading: const Icon(Icons.add_circle_outline),
                            title: const Text('Add Car'),
                            onTap: () async {
                              final newVehicle = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const AddCarScreen(),
                                ),
                              );
                              if (newVehicle != null) {
                                _refreshVehicles();
                              }
                            },
                          ),
                          if (carsSnapshot.hasData && carsSnapshot.data!.isNotEmpty)
                            ...carsSnapshot.data!.map((car) => Card(
                              margin: const EdgeInsets.symmetric(vertical: 8.0),
                              child: ListTile(
                                leading: car['img'] != null
                                    ? Image.memory(
                                        base64Decode(car['img']),
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.cover,
                                      )
                                    : const Icon(Icons.directions_car),
                                title: Text(car['vehicle_model']),
                                subtitle: Text(
                                    'Seats: ${car['num_seats']}, Features: ${car['features']}'),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit, color: Colors.blue),
                                      onPressed: () async {
                                        final updatedCar = await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                AddCarScreen(carData: car),
                                          ),
                                        );
                                        if (updatedCar != null) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(
                                                content:
                                                    Text('Car details updated successfully.')),
                                          );
                                          _refreshVehicles();
                                        }
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.red),
                                      onPressed: () => _deleteVehicle(car['_id'], true),
                                    ),
                                  ],
                                ),
                              ),
                            )),
                        ],
                      );
                    },
                  ),
                  
                  Divider(),

                  // Bikes Section
                  FutureBuilder<List<Map<String, dynamic>>?>(
                    future: _bikesFuture,
                    builder: (context, bikesSnapshot) {
                      if (bikesSnapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Bikes',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          ListTile(
                            leading: const Icon(Icons.add_circle_outline),
                            title: const Text('Add Bike'),
                            onTap: () async {
                              final newBike = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const AddTwoWheelerScreen(),
                                ),
                              );
                              if (newBike != null) {
                                _refreshVehicles();
                              }
                            },
                          ),
                          if (bikesSnapshot.hasData && bikesSnapshot.data!.isNotEmpty)
                            ...bikesSnapshot.data!.map((bike) => Card(
                              margin: const EdgeInsets.symmetric(vertical: 8.0),
                              child: ListTile(
                                leading: bike['img'] != null
                                    ? Image.memory(
                                        base64Decode(bike['img']),
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.cover,
                                      )
                                    : const Icon(Icons.motorcycle),
                                title: Text(bike['model']),
                                subtitle: Text(
                                    'Type: ${bike['bike_type']}, Features: ${bike['features']}'),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit, color: Colors.blue),
                                      onPressed: () async {
                                        final updatedBike = await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                AddTwoWheelerScreen(bikeData: bike),
                                          ),
                                        );
                                        if (updatedBike != null) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(
                                                content:
                                                    Text('Bike details updated successfully.')),
                                          );
                                          _refreshVehicles();
                                        }
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.red),
                                      onPressed: () => _deleteVehicle(bike['_id'], false),
                                    ),
                                  ],
                                ),
                              ),
                            )),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _deleteVehicle(String id, bool isCar) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete ${isCar ? 'Car' : 'Bike'}'),
        content: Text('Are you sure you want to delete this ${isCar ? 'car' : 'bike'}?'),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.of(ctx).pop(false),
          ),
          TextButton(
            child: const Text('OK'),
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final success = isCar
          ? await AuthService().deleteCar(id)
          : await AuthService().deleteBike(id);
      
      if (success) {
        _refreshVehicles();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to delete ${isCar ? 'car' : 'bike'}.')),
        );
      }
    }
  }
}
/*
class _ProfileScreenState extends State<ProfileScreen> {
  late Future<UserProfile?> _profileFuture;
  late Future<List<Map<String, dynamic>>?> _carsFuture;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    _profileFuture = AuthService().getProfile();
    _carsFuture = AuthService().fetchUserCars();
  }

  void _refreshCars() {
    setState(() {
      _carsFuture = AuthService().fetchUserCars();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text("Profile"),
        centerTitle: true,
      ),
      body: FutureBuilder<UserProfile?>(
        future: _profileFuture,
        builder: (context, profileSnapshot) {
          if (profileSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (profileSnapshot.hasError || profileSnapshot.data == null) {
            return const Center(child: Text("Failed to load profile."));
          }

          final user = profileSnapshot.data!;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Header
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: user.profilePicture != null
                            ? NetworkImage(user.profilePicture!)
                            : const AssetImage('assets/default_user.png')
                                as ImageProvider,
                      ),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${user.firstName} ${user.lastName}',
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            user.email,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      Spacer(),
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () {
                          Navigator.pushNamed(context, '/userprofile');
                        },
                      ),
                    ],
                  ),
                  const Divider(),
                  // Verify Profile Section
                  Text(
                    'Verify your profile',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  ListTile(
                    leading: Icon(Icons.add_circle_outline),
                    title: Text('Verify your Govt. ID'),
                    onTap: () {
                      Navigator.pushNamed(context, '/govtid');
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.add_circle_outline),
                    title: Text('Confirm email: ${user.email}'),
                    onTap: () {
                      // Trigger email confirmation
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green),
                    title: Text('Mobile No.'),
                    subtitle: Text(user.phoneNumber ?? 'Not provided'),
                  ),
                  Divider(),

                  // About You Section
                  Text(
                    'About You',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text(user.bio?.isNotEmpty == true
                        ? user.bio!
                        : 'Add a mini bio'),
                    onTap: () {
                      // Navigate to bio editing
                    },
                  ),

                  Divider(),

                  // Vehicles Section
                  FutureBuilder<List<Map<String, dynamic>>?>(
                    future: _carsFuture,
                    builder: (context, carsSnapshot) {
                      if (carsSnapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (carsSnapshot.hasError ||
                          carsSnapshot.data == null ||
                          carsSnapshot.data!.isEmpty) {
                        return ListTile(
                          leading: const Icon(Icons.add_circle_outline),
                          title: const Text('Add Vehicle'),
                          onTap: () async {
                            final newVehicle = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const AddCarScreen(),
                              ),
                            );
                            if (newVehicle != null) {
                              _refreshCars();
                            }
                          },
                        );
                      }

                      final cars = carsSnapshot.data!;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Vehicles',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          ListTile(
                            leading: const Icon(Icons.add_circle_outline),
                            title: const Text('Add Vehicle'),
                            onTap: () async {
                              final newVehicle = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const AddVehicleScreen(),
                                ),
                              );
                              if (newVehicle != null) {
                                _refreshCars();
                              }
                            },
                          ),
                          ...cars.map((car) => Card(
                                margin: const EdgeInsets.symmetric(vertical: 8.0),
                                child: ListTile(
                                  leading: car['img'] != null
                                      ? Image.memory(
                                          base64Decode(car['img']),
                                          width: 50,
                                          height: 50,
                                          fit: BoxFit.cover,
                                        )
                                      : const Icon(Icons.directions_car),
                                  title: Text(car['vehicle_model']),
                                  subtitle: Text(
                                      'Seats: ${car['num_seats']}, Features: ${car['features']}'),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit, color: Colors.blue),
                                        onPressed: () async {
                                          final updatedCar = await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => AddCarScreen(
                                                carData: car,
                                              ),
                                            ),
                                          );
                                          if (updatedCar != null) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(
                                                  content: Text(
                                                      'Car details updated successfully.')),
                                            );
                                            _refreshCars();
                                          }
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete, color: Colors.red),
                                        onPressed: () async {
                                          final confirm = await showDialog<bool>(
                                            context: context,
                                            builder: (ctx) => AlertDialog(
                                              title: const Text('Delete Car'),
                                              content: const Text(
                                                  'Are you sure you want to delete this car?'),
                                              actions: [
                                                TextButton(
                                                  child: const Text('Cancel'),
                                                  onPressed: () => Navigator.of(ctx).pop(false),
                                                ),
                                                TextButton(
                                                  child: const Text('OK'),
                                                  onPressed: () => Navigator.of(ctx).pop(true),
                                                ),
                                              ],
                                            ),
                                          );

                                          if (confirm == true) {
                                            final success =
                                                await AuthService().deleteCar(car['_id']);
                                            if (success) {
                                              _refreshCars();
                                            } else {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(
                                                    content:
                                                        Text('Failed to delete car.')),
                                              );
                                            }
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              )),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
*/