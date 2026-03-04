import 'package:flutter/material.dart';
import 'add_car_screen.dart'; // Import the AddCarScreen
import 'add_two_wheeler_screen.dart'; // Import the AddTwoWheelerScreen

class AddVehicleScreen extends StatelessWidget {
  const AddVehicleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.grey),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Add Vehicle',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.directions_car,
                      size: 100,
                    ),
                    onPressed: () {
                      // Navigate to AddCarScreen
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const AddCarScreen(),
                        ),
                      );
                    },
                  ),
                  const Text('Car', style: TextStyle(fontSize: 18)),
                ],
              ),
              Column(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.motorcycle,
                      size: 100,
                    ),
                    onPressed: () {
                      // Navigate to AddTwoWheelerScreen
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const AddTwoWheelerScreen(),
                        ),
                      );
                    },
                  ),
                  const Text('Motorcycle', style: TextStyle(fontSize: 18)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
