// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// // Import ProfileScreen
// import '../../services/auth-service.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int seatCount = 1;
//   bool isRecurring = false;
//   bool isReturn = false;
//   bool hasLuggage = false;
//   bool hasPets = false;

//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

//   // Future<String> fetchUserName() async {
//   //   SharedPreferences prefs = await SharedPreferences.getInstance();
//   //   return prefs.getString('username') ??
//   //       'User'; // Default to 'User' if not found
//   // }

//   Future<void> refreshProfile() async {
//     final authService = AuthService();
//     final profile = await authService.getProfile();
//     if (profile != null) {
//       setState(() {
//         // Force UI refresh
//       });
//     }
//   }

//   // Future<String> fetchUserName() async {
//   //   SharedPreferences prefs = await SharedPreferences.getInstance();
//   //   return prefs.getString('username') ?? 'User';
//   // }

//   Future<String> fetchUserName() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? username = prefs.getString('username');

//     if (username == null) {
//       // If username is not in preferences, try to fetch profile
//       final authService = AuthService();
//       final profile = await authService.getProfile();

//       if (profile != null) {
//         username = profile.fullName;
//         // Save to preferences for future use
//         await prefs.setString('username', username);
//       }
//     }

//     return username ?? 'User';
//   }

//   Future<String> getEmail() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     return prefs.getString('email') ?? 'email@example.com';
//   }

//   @override
//   void initState() {
//     super.initState();
//     refreshProfile(); // Refresh profile on page load
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       key: _scaffoldKey,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: FutureBuilder<String>(
//           future: fetchUserName(),
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return Text('Hi, ...', style: TextStyle(color: Colors.black));
//             } else if (snapshot.hasError) {
//               return Text('Hi, User', style: TextStyle(color: Colors.black));
//             } else {
//               return Text('Hi, ${snapshot.data}',
//                   style: TextStyle(color: Colors.black));
//             }
//           },
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.notifications, color: Colors.black),
//             onPressed: () {
//               Navigator.pushNamed(context, '/notification');
//             },
//           ),
//           IconButton(
//             icon: Icon(Icons.message, color: Colors.black),
//             onPressed: () {
//               Navigator.pushNamed(context, '/chats');
//             },
//           ),
//         ],
//         leading: IconButton(
//           icon: Icon(Icons.menu, color: Colors.black),
//           onPressed: () {
//             _scaffoldKey.currentState?.openDrawer();
//           },
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Find a ride",
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 16),
//             Text("Where are you going?"),
//             SizedBox(height: 8),
//             TextField(
//               decoration: InputDecoration(
//                 hintText: "From",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//             SizedBox(height: 8),
//             TextField(
//               decoration: InputDecoration(
//                 hintText: "To",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//             SizedBox(height: 16),
//             Text("When?"),
//             SizedBox(height: 8),
//             TextField(
//               decoration: InputDecoration(
//                 hintText: "Today, 5:30 PM",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//             SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text("Seat needed?"),
//                 Row(
//                   children: [
//                     IconButton(
//                       icon: Icon(Icons.remove),
//                       onPressed: () {
//                         setState(() {
//                           if (seatCount > 1) seatCount--;
//                         });
//                       },
//                     ),
//                     Text("$seatCount"),
//                     IconButton(
//                       icon: Icon(Icons.add),
//                       onPressed: () {
//                         setState(() {
//                           seatCount++;
//                         });
//                       },
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: 8),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text("Recurring Ride - Mon,Tue,Wed,Thur,Fri"),
//                 Switch(
//                   value: isRecurring,
//                   onChanged: (value) {
//                     setState(() {
//                       isRecurring = value;
//                     });
//                   },
//                 ),
//               ],
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text("Return"),
//                 Switch(
//                   value: isReturn,
//                   onChanged: (value) {
//                     setState(() {
//                       isReturn = value;
//                     });
//                   },
//                 ),
//               ],
//             ),
//             SizedBox(height: 8),
//             CheckboxListTile(
//               title: Text("Yes, I have luggage"),
//               value: hasLuggage,
//               onChanged: (value) {
//                 setState(() {
//                   hasLuggage = value!;
//                 });
//               },
//             ),
//             CheckboxListTile(
//               title: Text("I have Pets"),
//               value: hasPets,
//               onChanged: (value) {
//                 setState(() {
//                   hasPets = value!;
//                 });
//               },
//             ),
//             SizedBox(height: 16),
//             Center(
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.yellow,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 onPressed: () {
//                   // Replace with backend API Call for ride search
//                 },
//                 child: Text("Search"),
//               ),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: 0,
//         onTap: (index) {
//           switch (index) {
//             case 0:
//               Navigator.pushNamed(context, '/yourrides');
//               break;
//             case 1:
//               Navigator.pushNamed(context, '/search_ride');
//               break;
//             case 2:
//               Navigator.pushNamed(context, '/selectvehicle');
//               break;
//           }
//         },
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.list),
//             label: "Your Rides",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.search),
//             label: "Search Ride",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.create),
//             label: "Create Ride",
//           ),
//         ],
//       ),
//       drawer: Drawer(
//         child: ListView(
//           padding: EdgeInsets.zero,
//           children: <Widget>[
//             FutureBuilder<String>(
//               future: fetchUserName(),
//               builder: (context, snapshot) {
//                 return UserAccountsDrawerHeader(
//                   accountName: Text(snapshot.data ?? 'User'),
//                   accountEmail: FutureBuilder<String>(
//                     future: getEmail(), // Fetch the email
//                     builder: (context, emailSnapshot) {
//                       if (emailSnapshot.connectionState ==
//                           ConnectionState.waiting) {
//                         return Text(
//                             'Loading email...'); // Show loading while fetching
//                       } else if (emailSnapshot.hasError) {
//                         return Text('Error fetching email');
//                       } else {
//                         return Text(emailSnapshot.data ?? 'email@example.com');
//                       }
//                     },
//                   ),
//                   currentAccountPicture: CircleAvatar(
//                     backgroundColor: Colors.white,
//                     child: Icon(Icons.person, color: Colors.black),
//                   ),
//                 );
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.account_circle),
//               title: Text('Profile'),
//               onTap: () {
//                 Navigator.pushNamed(
//                     context, '/profile'); // Navigate to ProfileScreen
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.settings),
//               title: Text('Settings'),
//               onTap: () {
//                 Navigator.pushNamed(context, '/settings');
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.logout),
//               title: Text('Logout'),
//               onTap: () async {
//                 await AuthService().logout();
//                 Navigator.pushNamedAndRemoveUntil(
//                     context, '/login', (route) => false);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// //atharwa code home working with backend
// import 'package:flutter/material.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
// import 'package:dio/dio.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// // Import ProfileScreen
// import '../../services/auth-service.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int seatCount = 1;
//   bool isRecurring = false;
//   bool isReturn = false;
//   bool hasLuggage = false;
//   bool hasPets = false;

//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

//   final TextEditingController fromController = TextEditingController();
//   final TextEditingController toController = TextEditingController();
//   DateTime? selectedDate;
//   TimeOfDay? selectedTime;

//   Future<List<String>> fetchSuggestions(String query) async {
//     const String apiUrl = "https://nominatim.openstreetmap.org/search";
//     try {
//       final response = await Dio().get(apiUrl, queryParameters: {
//         "q": query,
//         "format": "json",
//         "addressdetails": 1,
//         "limit": 5
//       });

//       if (response.statusCode == 200) {
//         return (response.data as List)
//             .map<String>((item) => item["display_name"] as String)
//             .toList();
//       }
//     } catch (e) {
//       print("Error fetching suggestions: $e");
//     }
//     return [];
//   }

//   Future<void> refreshProfile() async {
//     final authService = AuthService();
//     final profile = await authService.getProfile();
//     if (profile != null) {
//       setState(() {
//         // Force UI refresh
//       });
//     }
//   }

//   Future<String> fetchUserName() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? username = prefs.getString('username');

//     if (username == null) {
//       // If username is not in preferences, try to fetch profile
//       final authService = AuthService();
//       final profile = await authService.getProfile();

//       if (profile != null) {
//         username = profile.fullName;
//         // Save to preferences for future use
//         await prefs.setString('username', username);
//       }
//     }

//     return username ?? 'User';
//   }

//   Future<String> getEmail() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     return prefs.getString('email') ?? 'email@example.com';
//   }

//   @override
//   void initState() {
//     super.initState();
//     refreshProfile(); // Refresh profile on page load
//   }

//   void performRideSearch() {
//     if (fromController.text.isEmpty ||
//         toController.text.isEmpty ||
//         selectedDate == null ||
//         selectedTime == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please fill all fields")),
//       );
//       return;
//     }

//     Navigator.pushNamed(
//       context,
//       '/select_transport',
//       arguments: {
//         'from': fromController.text,
//         'to': toController.text,
//         'date': selectedDate,
//         'time': selectedTime,
//       },
//     );
//   }

//   Future<void> _selectDate() async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2101),
//     );
//     if (picked != null) {
//       setState(() => selectedDate = picked);
//     }
//   }

//   Future<void> _selectTime() async {
//     final picked = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );
//     if (picked != null) {
//       setState(() => selectedTime = picked);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       key: _scaffoldKey,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: FutureBuilder<String>(
//           future: fetchUserName(),
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return Text('Hi, ...', style: TextStyle(color: Colors.black));
//             } else if (snapshot.hasError) {
//               return Text('Hi, User', style: TextStyle(color: Colors.black));
//             } else {
//               return Text('Hi, ${snapshot.data}',
//                   style: TextStyle(color: Colors.black));
//             }
//           },
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.notifications, color: Colors.black),
//             onPressed: () {
//               Navigator.pushNamed(context, '/notification');
//             },
//           ),
//           IconButton(
//             icon: Icon(Icons.message, color: Colors.black),
//             onPressed: () {
//               Navigator.pushNamed(context, '/chats');
//             },
//           ),
//         ],
//         leading: IconButton(
//           icon: Icon(Icons.menu, color: Colors.black),
//           onPressed: () {
//             _scaffoldKey.currentState?.openDrawer();
//           },
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TypeAheadField(
//               textFieldConfiguration: TextFieldConfiguration(
//                 controller: fromController,
//                 decoration: const InputDecoration(labelText: "From"),
//               ),
//               suggestionsCallback: fetchSuggestions,
//               itemBuilder: (context, suggestion) =>
//                   ListTile(title: Text(suggestion)),
//               onSuggestionSelected: (suggestion) =>
//                   fromController.text = suggestion,
//             ),
//             const SizedBox(height: 16),
//             TypeAheadField(
//               textFieldConfiguration: TextFieldConfiguration(
//                 controller: toController,
//                 decoration: const InputDecoration(labelText: "To"),
//               ),
//               suggestionsCallback: fetchSuggestions,
//               itemBuilder: (context, suggestion) =>
//                   ListTile(title: Text(suggestion)),
//               onSuggestionSelected: (suggestion) =>
//                   toController.text = suggestion,
//             ),
//             const SizedBox(height: 16),
//             GestureDetector(
//               onTap: _selectDate,
//               child: AbsorbPointer(
//                 child: TextField(
//                   controller: TextEditingController(
//                       text: selectedDate?.toLocal().toString().split(' ')[0] ??
//                           ''),
//                   decoration: const InputDecoration(labelText: "Select Date"),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//             GestureDetector(
//               onTap: _selectTime,
//               child: AbsorbPointer(
//                 child: TextField(
//                   controller: TextEditingController(
//                       text: selectedTime?.format(context) ?? ''),
//                   decoration: const InputDecoration(labelText: "Select Time"),
//                 ),
//               ),
//             ),
//             SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text("Seat needed?"),
//                 Row(
//                   children: [
//                     IconButton(
//                       icon: Icon(Icons.remove),
//                       onPressed: () {
//                         setState(() {
//                           if (seatCount > 1) seatCount--;
//                         });
//                       },
//                     ),
//                     Text("$seatCount"),
//                     IconButton(
//                       icon: Icon(Icons.add),
//                       onPressed: () {
//                         setState(() {
//                           seatCount++;
//                         });
//                       },
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: 8),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text("Recurring Ride - Mon,Tue,Wed,Thur,Fri"),
//                 Switch(
//                   value: isRecurring,
//                   onChanged: (value) {
//                     setState(() {
//                       isRecurring = value;
//                     });
//                   },
//                 ),
//               ],
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text("Return"),
//                 Switch(
//                   value: isReturn,
//                   onChanged: (value) {
//                     setState(() {
//                       isReturn = value;
//                     });
//                   },
//                 ),
//               ],
//             ),
//             SizedBox(height: 8),
//             CheckboxListTile(
//               title: Text("Yes, I have luggage"),
//               value: hasLuggage,
//               onChanged: (value) {
//                 setState(() {
//                   hasLuggage = value!;
//                 });
//               },
//             ),
//             CheckboxListTile(
//               title: Text("I have Pets"),
//               value: hasPets,
//               onChanged: (value) {
//                 setState(() {
//                   hasPets = value!;
//                 });
//               },
//             ),
//             const SizedBox(height: 32),
//             ElevatedButton(
//               onPressed: performRideSearch,
//               child: const Text("Search"),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: 0,
//         onTap: (index) {
//           switch (index) {
//             case 0:
//               Navigator.pushNamed(context, '/yourrides');
//               break;
//             case 1:
//               Navigator.pushNamed(context, '/search_ride');
//               break;
//             case 2:
//               Navigator.pushNamed(context, '/selectvehicle');
//               break;
//           }
//         },
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.list),
//             label: "Your Rides",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.search),
//             label: "Search Ride",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.create),
//             label: "Create Ride",
//           ),
//         ],
//       ),
//       drawer: Drawer(
//         child: ListView(
//           padding: EdgeInsets.zero,
//           children: <Widget>[
//             FutureBuilder<String>(
//               future: fetchUserName(),
//               builder: (context, snapshot) {
//                 return UserAccountsDrawerHeader(
//                   accountName: Text(snapshot.data ?? 'User'),
//                   accountEmail: FutureBuilder<String>(
//                     future: getEmail(),
//                     builder: (context, emailSnapshot) {
//                       if (emailSnapshot.connectionState ==
//                           ConnectionState.waiting) {
//                         return Text('Loading email...');
//                       } else if (emailSnapshot.hasError) {
//                         return Text('Error fetching email');
//                       } else {
//                         return Text(emailSnapshot.data ?? 'email@example.com');
//                       }
//                     },
//                   ),
//                   currentAccountPicture: CircleAvatar(
//                     backgroundColor: Colors.white,
//                     child: Icon(Icons.person, color: Colors.black),
//                   ),
//                 );
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.account_circle),
//               title: Text('Profile'),
//               onTap: () {
//                 Navigator.pushNamed(context, '/profile');
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.settings),
//               title: Text('Settings'),
//               onTap: () {
//                 Navigator.pushNamed(context, '/settings');
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.logout),
//               title: Text('Logout'),
//               onTap: () async {
//                 await AuthService().logout();
//                 Navigator.pushNamedAndRemoveUntil(
//                     context, '/login', (route) => false);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//working no swipe logic tanishk
import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/auth-service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int seatCount = 1;
  bool isRecurring = false;
  bool isReturn = false;
  bool hasLuggage = false;
  bool hasPets = false;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final TextEditingController fromController = TextEditingController();
  final TextEditingController toController = TextEditingController();
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  Future<List<String>> fetchSuggestions(String query) async {
    const String apiUrl = "https://nominatim.openstreetmap.org/search";
    try {
      final response = await Dio().get(apiUrl, queryParameters: {
        "q": query,
        "format": "json",
        "addressdetails": 1,
        "limit": 5
      });

      if (response.statusCode == 200) {
        return (response.data as List)
            .map<String>((item) => item["display_name"] as String)
            .toList();
      }
    } catch (e) {
      print("Error fetching suggestions: $e");
    }
    return [];
  }

  Future<void> refreshProfile() async {
    final authService = AuthService();
    final profile = await authService.getProfile();
    if (profile != null) {
      setState(() {
        // Force UI refresh
      });
    }
  }

  Future<String> fetchUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? username = prefs.getString('username');

    if (username == null) {
      final authService = AuthService();
      final profile = await authService.getProfile();

      if (profile != null) {
        username = profile.fullName;
        await prefs.setString('username', username);
      }
    }

    return username ?? 'User';
  }

  Future<String> getEmail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('email') ?? 'email@example.com';
  }

  @override
  void initState() {
    super.initState();
    refreshProfile();
  }

  void performRideSearch() {
    if (fromController.text.isEmpty ||
        toController.text.isEmpty ||
        selectedDate == null ||
        selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    Navigator.pushNamed(
      context,
      '/select_transport',
      arguments: {
        'from': fromController.text,
        'to': toController.text,
        'date': selectedDate,
        'time': selectedTime,
      },
    );
  }

  //swap
  void swapLocations() {
    setState(() {
      final temp = fromController.text;
      fromController.text = toController.text;
      toController.text = temp;
    });
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() => selectedTime = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: FutureBuilder<String>(
          future: fetchUserName(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Text('Hi, ...', style: TextStyle(color: Colors.black));
            } else if (snapshot.hasError) {
              return Text('Hi, User', style: TextStyle(color: Colors.black));
            } else {
              return Text('Hi, ${snapshot.data}',
                  style: TextStyle(color: Colors.black));
            }
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: Colors.black),
            onPressed: () {
              Navigator.pushNamed(context, '/notification');
            },
          ),
          IconButton(
            icon: Icon(Icons.message, color: Colors.black),
            onPressed: () {
              Navigator.pushNamed(context, '/chat_screen');
            },
          ),
        ],
        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.black),
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // TypeAheadField(
              //   textFieldConfiguration: TextFieldConfiguration(
              //     controller: fromController,
              //     decoration: const InputDecoration(labelText: "From"),
              //   ),
              //   suggestionsCallback: fetchSuggestions,
              //   itemBuilder: (context, suggestion) =>
              //       ListTile(title: Text(suggestion)),
              //   onSuggestionSelected: (suggestion) =>
              //       fromController.text = suggestion,
              // ),
              // TypeAheadField(
              //   textFieldConfiguration: TextFieldConfiguration(
              //     controller: fromController,
              //     decoration: const InputDecoration(labelText: "From"),
              //   ),
              //   suggestionsCallback: fetchSuggestions,
              //   itemBuilder: (context, suggestion) =>
              //       ListTile(title: Text(suggestion)),
              //   onSuggestionSelected: (suggestion) =>
              //       fromController.text = suggestion,
              // ),
              TypeAheadField(
                textFieldConfiguration: TextFieldConfiguration(
                  controller: fromController,
                  decoration: InputDecoration(
                    labelText: "From",
                    suffixIcon: IconButton(
                      icon: Icon(Icons.swap_vert),
                      onPressed: swapLocations,
                    ),
                  ),
                ),
                suggestionsCallback: fetchSuggestions,
                itemBuilder: (context, suggestion) =>
                    ListTile(title: Text(suggestion)),
                onSuggestionSelected: (suggestion) =>
                    fromController.text = suggestion,
              ),

              // // const SizedBox(height: 16),
              // IconButton(
              //   icon: Icon(Icons.swap_horiz),
              //   onPressed: swapLocations,
              // ),
              // TypeAheadField(
              //   textFieldConfiguration: TextFieldConfiguration(
              //     controller: toController,
              //     decoration: const InputDecoration(labelText: "To"),
              //   ),
              //   suggestionsCallback: fetchSuggestions,
              //   itemBuilder: (context, suggestion) =>
              //       ListTile(title: Text(suggestion)),
              //   onSuggestionSelected: (suggestion) =>
              //       toController.text = suggestion,
              // ),

              // //working ui
              // TypeAheadField(
              //   textFieldConfiguration: TextFieldConfiguration(
              //     controller: toController,
              //     decoration: const InputDecoration(labelText: "To"),
              //   ),
              //   suggestionsCallback: fetchSuggestions,
              //   itemBuilder: (context, suggestion) =>
              //       ListTile(title: Text(suggestion)),
              //   onSuggestionSelected: (suggestion) =>
              //       toController.text = suggestion,
              // ),

              TypeAheadField(
                textFieldConfiguration: TextFieldConfiguration(
                  controller: toController,
                  decoration: const InputDecoration(labelText: "To"),
                ),
                suggestionsCallback: fetchSuggestions,
                itemBuilder: (context, suggestion) =>
                    ListTile(title: Text(suggestion)),
                onSuggestionSelected: (suggestion) =>
                    toController.text = suggestion,
              ),

              const SizedBox(height: 16),
              GestureDetector(
                onTap: _selectDate,
                child: AbsorbPointer(
                  child: TextField(
                    controller: TextEditingController(
                        text:
                            selectedDate?.toLocal().toString().split(' ')[0] ??
                                ''),
                    decoration: const InputDecoration(labelText: "Select Date"),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: _selectTime,
                child: AbsorbPointer(
                  child: TextField(
                    controller: TextEditingController(
                        text: selectedTime?.format(context) ?? ''),
                    decoration: const InputDecoration(labelText: "Select Time"),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Seat needed?"),
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove),
                        onPressed: () {
                          setState(() {
                            if (seatCount > 1) seatCount--;
                          });
                        },
                      ),
                      Text("$seatCount"),
                      IconButton(
                        icon: Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            seatCount++;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Recurring Ride - Mon,Tue,Wed,Thur,Fri"),
                  Switch(
                    value: isRecurring,
                    onChanged: (value) {
                      setState(() {
                        isRecurring = value;
                      });
                    },
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Return"),
                  Switch(
                    value: isReturn,
                    onChanged: (value) {
                      setState(() {
                        isReturn = value;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                title: Text("Yes, I have luggage"),
                value: hasLuggage,
                onChanged: (value) {
                  setState(() {
                    hasLuggage = value!;
                  });
                },
              ),
              CheckboxListTile(
                title: Text("I have Pets"),
                value: hasPets,
                onChanged: (value) {
                  setState(() {
                    hasPets = value!;
                  });
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: performRideSearch,
                child: const Text("Search"),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, '/yourrides');
              break;
            case 1:
              Navigator.pushNamed(context, '/search_ride');
              break;
            case 2:
              Navigator.pushNamed(context, '/selectvehicle');
              break;
          }
        },
        items: const [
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
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            FutureBuilder<String>(
              future: fetchUserName(),
              builder: (context, snapshot) {
                return UserAccountsDrawerHeader(
                  accountName: Text(snapshot.data ?? 'User'),
                  accountEmail: FutureBuilder<String>(
                    future: getEmail(),
                    builder: (context, emailSnapshot) {
                      if (emailSnapshot.connectionState ==
                          ConnectionState.waiting) {
                        return Text('Loading email...');
                      } else if (emailSnapshot.hasError) {
                        return Text('Error fetching email');
                      } else {
                        return Text(emailSnapshot.data ?? 'email@example.com');
                      }
                    },
                  ),
                  currentAccountPicture: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Colors.black),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.account_circle),
              title: Text('Profile'),
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {
                Navigator.pushNamed(context, '/settings');
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'),
              onTap: () async {
                await AuthService().logout();
                Navigator.pushNamedAndRemoveUntil(
                    context, '/login', (route) => false);
              },
            ),
          ],
        ),
      ),
    );
  }
}
