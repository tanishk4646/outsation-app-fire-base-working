// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart'; // Import image picker package
// import 'dart:io'; // Import for file handling

// class UploadProfilePictureScreen extends StatefulWidget {
//   const UploadProfilePictureScreen({super.key});

//   @override
//   _UploadProfilePictureScreenState createState() =>
//       _UploadProfilePictureScreenState();
// }

// class _UploadProfilePictureScreenState
//     extends State<UploadProfilePictureScreen> {
//   final ImagePicker _picker = ImagePicker(); // Create an ImagePicker instance
//   File? _imageFile; // Holds the selected image file

//   // Method to select an image from the gallery
//   Future<void> _chooseFromGallery() async {
//     try {
//       final XFile? selectedImage =
//           await _picker.pickImage(source: ImageSource.gallery);
//       if (selectedImage != null) {
//         setState(() {
//           _imageFile = File(selectedImage.path); // Convert XFile to File
//         });
//       }
//     } catch (e) {
//       debugPrint("Error picking image: $e");
//     }
//   }

//   // Method to capture an image using the camera
//   Future<void> _takePicture() async {
//     try {
//       final XFile? capturedImage =
//           await _picker.pickImage(source: ImageSource.camera);
//       if (capturedImage != null) {
//         setState(() {
//           _imageFile = File(capturedImage.path); // Convert XFile to File
//         });
//       }
//     } catch (e) {
//       debugPrint("Error taking picture: $e");
//     }
//   }

//   // Method to handle saving the image (for example, upload to server)
//   void _saveProfilePicture() {
//     if (_imageFile != null) {
//       debugPrint("Image saved at path: ${_imageFile!.path}");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Profile picture uploaded successfully!')),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('No picture selected!')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Upload Profile Picture"),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // Display a profile picture or placeholder
//             CircleAvatar(
//               radius: 60,
//               backgroundImage:
//                   _imageFile != null ? FileImage(_imageFile!) : null,
//               child: _imageFile == null
//                   ? const Icon(Icons.person, size: 60)
//                   : null,
//             ),
//             const SizedBox(height: 20),
//             const Text(
//               "Don’t wear sunglasses, look straight ahead and make sure you’re alone.",
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16),
//             ),
//             const SizedBox(height: 30),
//             // Button to take a picture
//             ElevatedButton(
//               onPressed: _takePicture,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.amber,
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//               ),
//               child: const Text("Take a picture"),
//             ),
//             const SizedBox(height: 16),
//             // Button to choose from the gallery
//             ElevatedButton(
//               onPressed: _chooseFromGallery,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.amber,
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//               ),
//               child: const Text("Choose a picture"),
//             ),
//             const SizedBox(height: 30),
//             // Button to save the profile picture
//             if (_imageFile != null)
//               ElevatedButton(
//                 onPressed: _saveProfilePicture,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green,
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                 ),
//                 child: const Text("Save Profile Picture"),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // Import image picker package
import 'dart:io'; // Import for file handling

class UploadProfilePictureScreen extends StatefulWidget {
  const UploadProfilePictureScreen({super.key});

  @override
  _UploadProfilePictureScreenState createState() =>
      _UploadProfilePictureScreenState();
}

class _UploadProfilePictureScreenState
    extends State<UploadProfilePictureScreen> {
  final ImagePicker _picker = ImagePicker(); // Create an ImagePicker instance
  File? _imageFile; // Holds the selected image file

  // Method to select an image from the gallery
  Future<void> _chooseFromGallery() async {
    try {
      final XFile? selectedImage =
          await _picker.pickImage(source: ImageSource.gallery);
      if (selectedImage != null) {
        setState(() {
          _imageFile = File(selectedImage.path); // Convert XFile to File
        });
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  // Method to capture an image using the camera
  Future<void> _takePicture() async {
    try {
      final XFile? capturedImage =
          await _picker.pickImage(source: ImageSource.camera);
      if (capturedImage != null) {
        setState(() {
          _imageFile = File(capturedImage.path); // Convert XFile to File
        });
      }
    } catch (e) {
      debugPrint("Error taking picture: $e");
    }
  }

  // Method to handle saving the image (for example, upload to server)
  void _saveProfilePicture() {
    if (_imageFile != null) {
      debugPrint("Image saved at path: ${_imageFile!.path}");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile picture uploaded successfully!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No picture selected!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Upload Profile Picture"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Display a profile picture or placeholder
            CircleAvatar(
              radius: 60,
              backgroundImage:
                  _imageFile != null ? FileImage(_imageFile!) : null,
              child: _imageFile == null
                  ? const Icon(Icons.person, size: 60)
                  : null,
            ),
            const SizedBox(height: 20),
            const Text(
              "Don’t wear sunglasses, look straight ahead and make sure you’re alone.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            // Button to take a picture
            ElevatedButton(
              onPressed: _takePicture,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text("Take a picture"),
            ),
            const SizedBox(height: 16),
            // Button to choose from the gallery
            ElevatedButton(
              onPressed: _chooseFromGallery,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text("Choose a picture"),
            ),
            const SizedBox(height: 30),
            // Button to save the profile picture
            if (_imageFile != null)
              ElevatedButton(
                onPressed: _saveProfilePicture,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("Save Profile Picture"),
              ),
          ],
        ),
      ),
    );
  }
}
