// import 'package:flutter/material.dart';

// class TransportSelectionScreen extends StatelessWidget {
//   const TransportSelectionScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context); // Navigate back to the previous screen
//           },
//         ),
//         title: const Text('Select Transport'),
//       ),
//       backgroundColor: Colors.white,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text(
//               "Select your transport",
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//             const SizedBox(height: 40),
//             _buildTransportOption(
//               context,
//               iconPath: 'assets/car.png', // Add your car icon here
//               label: 'Car',
//             ),
//             const SizedBox(height: 20),
//             _buildTransportOption(
//               context,
//               iconPath: 'assets/two_wheeler.png', // Add your two-wheeler icon here
//               label: 'Two Wheeler',
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTransportOption(BuildContext context,
//       {required String iconPath, required String label}) {
//     return GestureDetector(
//       onTap: () {
//         // Handle selection with navigation
//         print('Selected: $label');
//         Navigator.pushNamed(context, '/list_rides');
//         // TODO: Implement navigation logic for car and two wheeler based on selection
//       },
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 20),
//         decoration: BoxDecoration(
//           color: Colors.amber.shade200,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 4,
//               offset: Offset(2, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(
//               iconPath,
//               width: 60,
//               height: 60,
//             ),
//             const SizedBox(height: 10),
//             Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black87,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class TransportSelectionScreen extends StatelessWidget {
//   const TransportSelectionScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final searchCriteria = ModalRoute.of(context)?.settings.arguments as Map;

//     void navigateToRideList(String transportType) {
//       Navigator.pushNamed(
//         context,
//         '/list_rides',
//         arguments: {
//           ...searchCriteria,
//           'transportType': transportType,
//         },
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(title: const Text('Select Transport')),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             ElevatedButton(
//               onPressed: () => navigateToRideList('Car'),
//               child: const Text("Car"),
//             ),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () => navigateToRideList('Two Wheeler'),
//               child: const Text("Two Wheeler"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class TransportSelectionScreen extends StatelessWidget {
  const TransportSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final searchCriteria =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

    void navigateToRideList(String transportType) {
      Navigator.pushNamed(
        context,
        '/list_rides',
        arguments: {
          ...searchCriteria,
          'transportType': transportType,
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Select Transport')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => navigateToRideList('Car'),
              child: const Text("Car"),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => navigateToRideList('Two Wheeler'),
              child: const Text("Two Wheeler"),
            ),
          ],
        ),
      ),
    );
  }
}
