// import 'package:flutter/material.dart';

// class DocumentSelectionScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             // Handle back button
//           },
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Which document would you like to upload?",
//               style: TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             SizedBox(height: 20),
//             buildDocumentTile("Passport", "Face photo page"),
//             buildDivider(),
//             buildDocumentTile("Aadhaar card", "Front and Back"),
//             buildDivider(),
//             buildDocumentTile("PAN card", "Front and Back"),
//             buildDivider(),
//             buildDocumentTile("Driving Licence", "Front and Back"),
//             buildDivider(),
//             buildDocumentTile("RC Book", ""),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildDocumentTile(String title, String subtitle) {
//     return ListTile(
//       contentPadding: EdgeInsets.zero,
//       title: Text(
//         title,
//         style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
//       ),
//       subtitle: subtitle.isNotEmpty
//           ? Text(
//               subtitle,
//               style: TextStyle(fontSize: 14, color: Colors.grey),
//             )
//           : null,
//       trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black),
//       onTap: () {
//         // Handle tile tap
//       },
//     );
//   }

//   Widget buildDivider() {
//     return Divider(
//       color: Colors.grey[300],
//       thickness: 1,
//       height: 20,
//     );
//   }
// }

import 'package:flutter/material.dart';

class DocumentSelectionPage extends StatelessWidget {
  const DocumentSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Which document would you like to upload?'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView(
        children: [
          _buildDocumentOption('Passport', 'Face photo page', () {
            // Navigate to the next screen for passport upload
            Navigator.pushNamed(context, '/passportUpload');
          }),
          _buildDocumentOption('Aadhaar card', 'Front and Back', () {
            // Navigate to the next screen for Aadhaar card upload
            Navigator.pushNamed(context, '/aadhaarUpload');
          }),
          _buildDocumentOption('PAN card', 'Front and Back', () {
            // Navigate to the next screen for PAN card upload
            Navigator.pushNamed(context, '/panCardUpload');
          }),
          _buildDocumentOption('Driving Licence', 'Front and Back', () {
            // Navigate to the next screen for Driving Licence upload
            Navigator.pushNamed(context, '/drivingLicenceUpload');
          }),
          _buildDocumentOption('RC Book', '', () {
            // Navigate to the next screen for RC Book upload
            Navigator.pushNamed(context, '/rcBookUpload');
          }),
        ],
      ),
    );
  }

  Widget _buildDocumentOption(String title, String description, VoidCallback onTap) {
    return ListTile(
      title: Text(title),
      subtitle: Text(description),
      trailing: Icon(Icons.arrow_forward_ios),
      onTap: onTap,
    );
  }
}
