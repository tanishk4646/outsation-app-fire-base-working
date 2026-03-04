// import 'package:flutter/material.dart';
// // import '../services/auth-service.dart';
// // import '../services/profile_model.dart';
// import '../../../../services/auth-service.dart';
// import '../../../../services/profile_model.dart';
// import 'picture_screen.dart'; // Correct import for PictureScreen

// class UserProfileScreen extends StatefulWidget {
//   const UserProfileScreen({super.key});

//   @override
//   _UserProfileScreenState createState() => _UserProfileScreenState();
// }

// class _UserProfileScreenState extends State<UserProfileScreen> {
//   late Future<UserProfile?> _profileFuture;

//   // Controllers for editable fields
//   final TextEditingController _firstNameController = TextEditingController();
//   final TextEditingController _lastNameController = TextEditingController();
//   final TextEditingController _bioController = TextEditingController();

//   String experienceLevel = "Newcomer";
//   bool isPhoneConfirmed = false;

//   @override
//   void initState() {
//     super.initState();
//     _profileFuture = _fetchProfile(); // Fetch the profile data
//   }

//   // Fetch the user profile from the backend
//   Future<UserProfile?> _fetchProfile() async {
//     try {
//       return await AuthService().getProfile();
//     } catch (e) {
//       print('Error fetching profile: $e');
//       return null; // Return null if there's an error
//     }
//   }

//   // Save updated user profile data to the backend
//   void _saveUserProfile() async {
//     final firstName = _firstNameController.text;
//     final lastName = _lastNameController.text;
//     final phoneNumber =
//         "1234567890"; // Example phone number, ideally fetched from the user
//     final profilePicture = "https://example.com/profile.jpg"; // Example URL
//     final bio = _bioController.text;

//     // Call the updateProfile method from AuthService to update the profile
//     final success = await AuthService().updateProfile(
//       firstName: firstName,
//       lastName: lastName,
//       phoneNumber: phoneNumber,
//       profilePicture: profilePicture,
//       bio: bio,
//       additionalMetadata: {
//         'experience_level': experienceLevel,
//       },
//     );

//     // Show success or failure message
//     if (success) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Profile updated successfully!')),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to update profile.')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("User Profile"),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context); // Navigate back when back button is pressed
//           },
//         ),
//       ),
//       body: FutureBuilder<UserProfile?>(
//         future: _profileFuture,
//         builder: (context, snapshot) {
//           // Display loading indicator while waiting for the profile data
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           }

//           // Handle errors or when profile data is null
//           if (snapshot.hasError || snapshot.data == null) {
//             return Center(child: Text("Failed to load profile."));
//           }

//           // Assign fetched profile data to text controllers for display
//           final user = snapshot.data!;
//           _firstNameController.text = user.firstName;
//           _lastNameController.text = user.lastName;
//           _bioController.text = user.bio ?? "";
//           isPhoneConfirmed = user.phoneNumber.isNotEmpty;

//           return Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Profile Picture Section
//                   Center(
//                     child: Column(
//                       children: [
//                         CircleAvatar(
//                           radius: 40,
//                           backgroundImage: user.profilePicture != null
//                               ? NetworkImage(user.profilePicture!)
//                               : AssetImage('assets/images/default_avatar.png')
//                                   as ImageProvider,
//                         ),
//                         SizedBox(height: 8),
//                         TextButton(
//                           onPressed: () {
//                             // Direct navigation to PictureScreen
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => PictureScreen(),
//                               ),
//                             );
//                           },
//                           child: Text("Change Profile Picture"),
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: 20),

//                   // First Name Field
//                   TextField(
//                     controller: _firstNameController,
//                     decoration: InputDecoration(
//                       labelText: "First Name",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                   SizedBox(height: 16),

//                   // Last Name Field
//                   TextField(
//                     controller: _lastNameController,
//                     decoration: InputDecoration(
//                       labelText: "Last Name",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                   SizedBox(height: 16),

//                   // Experience Level Dropdown
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text("Experience Level:"),
//                       DropdownButton<String>(
//                         value: experienceLevel,
//                         items: ["Newcomer", "Intermediate", "Expert"]
//                             .map((level) => DropdownMenuItem(
//                                   value: level,
//                                   child: Text(level),
//                                 ))
//                             .toList(),
//                         onChanged: (value) {
//                           setState(() {
//                             experienceLevel = value!;
//                           });
//                         },
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 16),

//                   // Confirmed Phone Number Checkbox (Read-only)
//                   Row(
//                     children: [
//                       Checkbox(
//                         value: isPhoneConfirmed,
//                         onChanged: null, // Read-only checkbox
//                       ),
//                       Text("Confirmed Phone Number"),
//                     ],
//                   ),
//                   SizedBox(height: 16),

//                   // Bio Field (Editable)
//                   TextField(
//                     controller: _bioController,
//                     maxLines: 3,
//                     decoration: InputDecoration(
//                       labelText: "About User",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                   SizedBox(height: 16),

//                   // Save Button
//                   Center(
//                     child: ElevatedButton(
//                       onPressed: _saveUserProfile,
//                       child: Text("Save"),
//                     ),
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

// //working just comment due to integration of tanmay profile screens
// import 'package:flutter/material.dart';
// import '../../../../services/auth-service.dart';
// import '../../../../services/profile_model.dart';
// import 'picture_screen.dart';
// import 'dart:typed_data';
// import 'dart:convert';

// class UserProfileScreen extends StatefulWidget {
//   const UserProfileScreen({super.key});

//   @override
//   _UserProfileScreenState createState() => _UserProfileScreenState();
// }

// class _UserProfileScreenState extends State<UserProfileScreen> {
//   late Future<UserProfile?> _profileFuture;

//   // Controllers for editable fields
//   final TextEditingController _firstNameController = TextEditingController();
//   final TextEditingController _lastNameController = TextEditingController();
//   final TextEditingController _bioController = TextEditingController();
//   final TextEditingController _dobController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();

//   String experienceLevel = "Newcomer";
//   bool isPhoneConfirmed = false;

//   @override
//   void initState() {
//     super.initState();
//     _profileFuture = _fetchProfile(); // Fetch the profile data
//   }

//   // Fetch the user profile from the backend
//   Future<UserProfile?> _fetchProfile() async {
//     try {
//       return await AuthService().getProfile();
//     } catch (e) {
//       print('Error fetching profile: $e');
//       return null; // Return null if there's an error
//     }
//   }

//   // Save updated user profile data to the backend
//   void _saveUserProfile() async {
//     final firstName = _firstNameController.text;
//     final lastName = _lastNameController.text;
//     final dob = _dobController.text;
//     final phoneNumber = _phoneController.text;
//     final profilePicture = ""; // Example URL
//     final bio = _bioController.text;

//     // Call the updateProfile method from AuthService to update the profile
//     final success = await AuthService().updateProfile(
//       firstName: firstName,
//       lastName: lastName,
//       phoneNumber: phoneNumber,
//       // dateOfBirth: dob,
//       profilePicture: profilePicture,
//       bio: bio,
//       additionalMetadata: {
//         'experience_level': experienceLevel,
//       },
//     );

//     // Show success or failure message
//     if (success) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Profile updated successfully!')),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to update profile.')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("User Profile"),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context); // Navigate back when back button is pressed
//           },
//         ),
//       ),
//       body: FutureBuilder<UserProfile?>(
//         future: _profileFuture,
//         builder: (context, snapshot) {
//           // Display loading indicator while waiting for the profile data
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           }

//           // Handle errors or when profile data is null
//           if (snapshot.hasError || snapshot.data == null) {
//             return Center(child: Text("Failed to load profile."));
//           }

//           // Assign fetched profile data to text controllers for display
//           final user = snapshot.data!;
//           _firstNameController.text = user.firstName;
//           _lastNameController.text = user.lastName;
//           _bioController.text = user.bio ?? "";
//           _dobController.text = user.dateOfBirth ?? "DD/MM/YYYY";
//           _phoneController.text = user.phoneNumber;
//           isPhoneConfirmed = user.phoneNumber.isNotEmpty;

//           return Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Profile Picture Section
//                   Center(
//                     child: Column(
//                       children: [
//                         CircleAvatar(
//                           radius: 40,
//                           backgroundImage: (user.profilePicture != null ||
//                                   user.profilePicture != "")
//                               ? MemoryImage(base64Decode(user.profilePicture!))
//                               : AssetImage('assets/images/default_avatar.png')
//                                   as ImageProvider,
//                         ),
//                         SizedBox(height: 8),
//                         TextButton(
//                           onPressed: () {
//                             // Direct navigation to PictureScreen
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => PictureScreen(),
//                               ),
//                             );
//                           },
//                           child: Text("Change Profile Picture"),
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: 20),

//                   // First Name Field
//                   TextField(
//                     controller: _firstNameController,
//                     decoration: InputDecoration(
//                       labelText: "First Name",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                   SizedBox(height: 16),

//                   // Last Name Field
//                   TextField(
//                     controller: _lastNameController,
//                     decoration: InputDecoration(
//                       labelText: "Last Name",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                   SizedBox(height: 16),

//                   // Date of Birth Field
//                   TextField(
//                     controller: _dobController,
//                     decoration: InputDecoration(
//                       labelText: "Date of Birth",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                   SizedBox(height: 16),

//                   // Email Address (Read-only)
//                   TextField(
//                     decoration: InputDecoration(
//                       labelText: "Email Address",
//                       border: OutlineInputBorder(),
//                     ),
//                     controller: TextEditingController(text: user.email),
//                     readOnly: true,
//                   ),
//                   SizedBox(height: 16),

//                   // Mobile Phone Field
//                   TextField(
//                     controller: _phoneController,
//                     decoration: InputDecoration(
//                       labelText: "Mobile Phone",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                   SizedBox(height: 16),

//                   // Experience Level Dropdown
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text("Experience Level:"),
//                       DropdownButton<String>(
//                         value: experienceLevel,
//                         items: ["Newcomer", "Intermediate", "Expert"]
//                             .map((level) => DropdownMenuItem(
//                                   value: level,
//                                   child: Text(level),
//                                 ))
//                             .toList(),
//                         onChanged: (value) {
//                           setState(() {
//                             experienceLevel = value!;
//                           });
//                         },
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 16),

//                   // Confirmed Phone Number Checkbox (Read-only)
//                   Row(
//                     children: [
//                       Checkbox(
//                         value: isPhoneConfirmed,
//                         onChanged: null, // Read-only checkbox
//                       ),
//                       Text("Confirmed Phone Number"),
//                     ],
//                   ),
//                   SizedBox(height: 16),

//                   // Bio Field (Editable)
//                   TextField(
//                     controller: _bioController,
//                     maxLines: 3,
//                     decoration: InputDecoration(
//                       labelText: "About User",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                   SizedBox(height: 16),

//                   // Save Button
//                   Center(
//                     child: ElevatedButton(
//                       onPressed: _saveUserProfile,
//                       child: Text("Save"),
//                     ),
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

import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // Import image picker package
import '../../../../services/auth-service.dart';
import '../../../../services/profile_model.dart';
import 'picture_screen.dart'; // Correct import for PictureScreen

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  _UserProfileScreenState createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  late Future<UserProfile?> _profileFuture;
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  String experienceLevel = "Newcomer";
  bool isPhoneConfirmed = false;

  // Declare image variable for profile picture
  String? profilePictureBase64;
  bool isSaving = false; // Flag to show loading spinner when saving

  @override
  void initState() {
    super.initState();
    _profileFuture = _fetchProfile();
  }

  // Fetch the user profile from the backend
  Future<UserProfile?> _fetchProfile() async {
    try {
      final userProfile = await AuthService().getProfile();
      // Save the profile picture (assuming the picture is base64 encoded)
      profilePictureBase64 = userProfile?.profilePicture;
      return userProfile;
    } catch (e) {
      print('Error fetching profile: $e');
      return null;
    }
  }

  // Save updated user profile data to the backend
  void _saveUserProfile() async {
    setState(() {
      isSaving = true; // Set loading state to true
    });

    final firstName = _firstNameController.text;
    final lastName = _lastNameController.text;
    final phoneNumber = _phoneController.text;
    final bio = _bioController.text;

    final success = await AuthService().updateProfile(
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
      profilePicture: profilePictureBase64, // Send base64 profile picture
      bio: bio,
      additionalMetadata: {
        'experience_level': experienceLevel,
      },
    );

    setState(() {
      isSaving = false; // Set loading state to false after saving
    });

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Profile updated successfully!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to update profile.')),
      );
    }
  }

  // Function to pick an image from the gallery
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        profilePictureBase64 = base64Encode(bytes); // Convert image to base64
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("User Profile"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Navigate back when back button is pressed
          },
        ),
      ),
      body: FutureBuilder<UserProfile?>(
        future: _profileFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || snapshot.data == null) {
            return Center(child: Text("Failed to load profile."));
          }

          final user = snapshot.data!;
          _firstNameController.text = user.firstName;
          _lastNameController.text = user.lastName;
          _bioController.text = user.bio ?? "";
          _dobController.text = user.dateOfBirth ?? "DD/MM/YYYY";
          _phoneController.text = user.phoneNumber;
          isPhoneConfirmed = user.phoneNumber.isNotEmpty;

          // Decode the base64 string to bytes if profilePictureBase64 exists
          Uint8List? profileImageBytes;
          if (profilePictureBase64 != null) {
            profileImageBytes = base64Decode(profilePictureBase64!);
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Picture Section
                  Center(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundImage: profileImageBytes != null
                              ? MemoryImage(profileImageBytes)
                              : AssetImage('assets/images/default_avatar.png')
                                  as ImageProvider,
                        ),
                        SizedBox(height: 8),
                        TextButton(
                          onPressed: _pickImage, // Pick image on tap
                          child: Text("Change Profile Picture"),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  // First Name Field
                  TextField(
                    controller: _firstNameController,
                    decoration: InputDecoration(
                      labelText: "First Name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),

                  // Last Name Field
                  TextField(
                    controller: _lastNameController,
                    decoration: InputDecoration(
                      labelText: "Last Name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),

                  // Date of Birth Field
                  TextField(
                    controller: _dobController,
                    decoration: InputDecoration(
                      labelText: "Date of Birth",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),

                  // Email Address (Read-only)
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Email Address",
                      border: OutlineInputBorder(),
                    ),
                    controller: TextEditingController(text: user.email),
                    readOnly: true,
                  ),
                  SizedBox(height: 16),

                  // Mobile Phone Field
                  TextField(
                    controller: _phoneController,
                    decoration: InputDecoration(
                      labelText: "Mobile Phone",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),

                  // Experience Level Dropdown
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Experience Level:"),
                      DropdownButton<String>(
                        value: experienceLevel,
                        items: ["Newcomer", "Intermediate", "Expert"]
                            .map((level) => DropdownMenuItem(
                                  value: level,
                                  child: Text(level),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            experienceLevel = value!;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 16),

                  // Confirmed Phone Number Checkbox (Read-only)
                  Row(
                    children: [
                      Checkbox(
                        value: isPhoneConfirmed,
                        onChanged: null, // Read-only checkbox
                      ),
                      Text("Confirmed Phone Number"),
                    ],
                  ),
                  SizedBox(height: 16),

                  // Bio Field (Editable)
                  TextField(
                    controller: _bioController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: "About User",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),

                  // Save Button
                  Center(
                    child: ElevatedButton(
                      onPressed: isSaving ? null : _saveUserProfile,
                      child:
                          isSaving ? CircularProgressIndicator() : Text("Save"),
                    ),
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
