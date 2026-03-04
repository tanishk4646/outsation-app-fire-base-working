import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import '../../../../services/auth-service.dart';

class AddCarScreen extends StatefulWidget {
  final Map<String, dynamic>? carData;

  const AddCarScreen({super.key, this.carData});

  @override
  _AddCarScreenState createState() => _AddCarScreenState();
}

class _AddCarScreenState extends State<AddCarScreen> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, String> _carData = {};
  String? _carImageBase64;
  String? _rcBook;
  String? _ownerId;

  @override
  void initState() {
    super.initState();
    if (widget.carData != null) {
      _carData['id'] = widget.carData!['_id'] ?? '';
      _carData['vehicleModel'] = widget.carData!['vehicle_model'] ?? '';
      _carData['type'] = widget.carData!['type'] ?? '';
      _carData['numSeats'] = widget.carData!['num_seats']?.toString() ?? '';
      _carData['registrationNumber'] =
          widget.carData!['registration_number'] ?? '';
      _carData['features'] = widget.carData!['features'] ?? '';
      _carImageBase64 = widget.carData!['img'];
      _rcBook = widget.carData!['rc_book'];
      _ownerId = widget.carData!['owner_id'];
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final carData = {
        "_id": _carData['id'] ?? '',
        "img": _carImageBase64 ?? '',
        "vehicle_model": _carData['vehicleModel'] ?? '',
        "type": _carData['type'] ?? '',
        "num_seats": int.parse(_carData['numSeats'] ?? '0'),
        "features": _carData['features'] ?? '',
        "rc_book": _rcBook ?? '',
        "owner_id": _ownerId ?? '',
      };

      // Include 'registration_number' for both new cars and updates
      carData["registration_number"] = _carData['registrationNumber'] ?? '';

      try {
        if (widget.carData != null) {
          print("Updating car with payload: $carData");
          final response =
              await AuthService().updateCar(widget.carData!['_id'], carData);
          if (response != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                  content: Text('Car details updated successfully.')),
            );
            Navigator.pop(context, response);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Failed to update car details.')),
            );
          }
        } else {
          print("Adding car with payload: $carData");
          final response = await AuthService().addCar(carData);
          if (response != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Car added successfully.')),
            );
            Navigator.pop(context, carData);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Failed to add car.')),
            );
          }
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
        print("Error: $e");
      }
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _carImageBase64 = base64Encode(bytes);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.carData != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Car' : 'Add a Car'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 16.0),
              _carImageBase64 != null
                  ? Image.memory(
                      base64Decode(_carImageBase64!),
                      height: 150.0,
                    )
                  : Image.asset(
                      'assets/car_image.png',
                      height: 150.0,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.directions_car,
                          size: 150.0,
                          color: Colors.grey,
                        );
                      },
                    ),
              const SizedBox(height: 16.0),
              const Text(
                'Upload the image of Car',
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Take a picture'),
                  ),
                  const SizedBox(width: 16.0),
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo),
                    label: const Text('Choose a picture'),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                initialValue: _carData['vehicleModel'],
                decoration: const InputDecoration(
                  labelText: 'Vehicle Model',
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) => _carData['vehicleModel'] = value ?? '',
                validator: (value) => value == null || value.isEmpty
                    ? 'Vehicle model is required'
                    : null,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                initialValue: _carData['type'],
                decoration: const InputDecoration(
                  labelText: 'Type',
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) => _carData['type'] = value ?? '',
                validator: (value) =>
                    value == null || value.isEmpty ? 'Type is required' : null,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                initialValue: _carData['registrationNumber'],
                decoration: const InputDecoration(
                  labelText: 'Registration Number',
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) =>
                    _carData['registrationNumber'] = value ?? '',
                enabled: !isEditing, // Editable only when adding
                validator: (value) =>
                    value == null || value.isEmpty && !isEditing
                        ? 'Registration number is required'
                        : null,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                initialValue: _carData['numSeats'],
                decoration: const InputDecoration(
                  labelText: 'Seats',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onSaved: (value) => _carData['numSeats'] = value ?? '',
                validator: (value) => value == null || value.isEmpty
                    ? 'Number of seats is required'
                    : null,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                initialValue: _carData['features'],
                decoration: const InputDecoration(
                  labelText: 'Features',
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) => _carData['features'] = value ?? '',
              ),
              const SizedBox(height: 32.0),
              ElevatedButton(
                onPressed: _submit,
                child: Text(isEditing ? 'Update' : 'Add'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
