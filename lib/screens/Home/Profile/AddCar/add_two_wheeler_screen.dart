import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import '../../../../services/auth-service.dart';

class AddTwoWheelerScreen extends StatefulWidget {
  final Map<String, dynamic>? bikeData;

  const AddTwoWheelerScreen({super.key, this.bikeData});

  @override
  _AddTwoWheelerScreenState createState() => _AddTwoWheelerScreenState();
}

class _AddTwoWheelerScreenState extends State<AddTwoWheelerScreen> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, dynamic> _bikeData = {};
  final TextEditingController _featureController = TextEditingController();
  String? _bikeImageBase64;
  bool _hasPassengerSeat = false;
  List<String> _features = [];

  @override
  void initState() {
    super.initState();
    if (widget.bikeData != null) {
      _bikeData['id'] = widget.bikeData!['_id'] ?? '';
      _bikeData['model'] = widget.bikeData!['model'] ?? '';
      _bikeData['type'] = widget.bikeData!['type'] ?? '';
      _bikeData['registrationNumber'] =
          widget.bikeData!['registration_number'] ?? '';
      _hasPassengerSeat = widget.bikeData!['has_passenger_seat'] ?? false;
      _features = List<String>.from(widget.bikeData!['features'] ?? []);
      _bikeImageBase64 = widget.bikeData!['img'];
    }
  }

  @override
  void dispose() {
    _featureController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final bikeData = {
        "_id": _bikeData['id'] ?? '',
        "model": _bikeData['model'] ?? '',
        "type": _bikeData['type'] ?? '',
        "registration_number": _bikeData['registrationNumber'] ?? '',
        "has_passenger_seat": _hasPassengerSeat,
        "features": _features,
        "img": _bikeImageBase64 ?? '',
      };

      try {
        final response = await AuthService().addTwoWheeler(bikeData);
        if (response != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Two-wheeler added successfully.')),
          );
          Navigator.pop(context, bikeData);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to add two-wheeler.')),
          );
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
        _bikeImageBase64 = base64Encode(bytes);
      });
    }
  }

  void _addFeature() {
    final feature = _featureController.text.trim();
    if (feature.isNotEmpty && !_features.contains(feature)) {
      setState(() {
        _features.add(feature);
        _featureController.clear();
      });
    }
  }

  void _removeFeature(String feature) {
    setState(() {
      _features.remove(feature);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Two-Wheeler'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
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
              _bikeImageBase64 != null
                  ? Image.memory(
                      base64Decode(_bikeImageBase64!),
                      height: 150.0,
                    )
                  : Icon(
                      Icons.motorcycle,
                      size: 150.0,
                      color: Colors.grey.shade600,
                    ),
              const SizedBox(height: 16.0),
              const Text(
                'Upload the image of Two-Wheeler',
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Take a picture'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow,
                      foregroundColor: Colors.black,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.image),
                    label: const Text('Choose a picture'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow,
                      foregroundColor: Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                initialValue: _bikeData['model'],
                decoration: InputDecoration(
                  labelText: 'Vehicle Model',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onSaved: (value) => _bikeData['model'] = value ?? '',
                validator: (value) => value == null || value.isEmpty
                    ? 'Vehicle model is required'
                    : null,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                initialValue: _bikeData['type'],
                decoration: InputDecoration(
                  labelText: 'Type',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onSaved: (value) => _bikeData['type'] = value ?? '',
                validator: (value) =>
                    value == null || value.isEmpty ? 'Type is required' : null,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                initialValue: _bikeData['registrationNumber'],
                decoration: InputDecoration(
                  labelText: 'Registration Number',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onSaved: (value) =>
                    _bikeData['registrationNumber'] = value ?? '',
                validator: (value) => value == null || value.isEmpty
                    ? 'Registration number is required'
                    : null,
              ),
              const SizedBox(height: 16.0),
              CheckboxListTile(
                title: const Text('Has Passenger Seat'),
                value: _hasPassengerSeat,
                onChanged: (bool? value) {
                  setState(() {
                    _hasPassengerSeat = value ?? false;
                  });
                },
              ),
              const SizedBox(height: 16.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Features:'),
                  Wrap(
                    spacing: 8.0,
                    children: _features
                        .map((feature) => Chip(
                              label: Text(feature),
                              onDeleted: () => _removeFeature(feature),
                            ))
                        .toList(),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _featureController,
                          decoration: InputDecoration(
                            labelText: 'Add Feature',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onSubmitted: (_) => _addFeature(),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: _addFeature,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32.0),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 15,
                  ),
                ),
                child: const Text(
                  'Add Two-Wheeler',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


/*
import 'package:flutter/material.dart';

import '../Documentselection/rc_book_screen.dart';
//import 'rc_book_screen.dart'; // Import RcBookScreen

class AddTwoWheelerScreen extends StatelessWidget {
  const AddTwoWheelerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('Two-Wheeler'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Upload the image of Two-Wheeler',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Icon(
                Icons.motorcycle,
                size: 150,
                color: Colors.grey.shade600,
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      // Add functionality to take a picture
                    },
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Take a picture'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow,
                      foregroundColor: Colors.black,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Add functionality to choose a picture
                    },
                    icon: const Icon(Icons.image),
                    label: const Text('Choose a picture'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow,
                      foregroundColor: Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Input fields for vehicle details
              const _CustomInputField(hintText: 'Vehicle Model'),
              const _CustomInputField(hintText: 'Type'),
              const _CustomInputField(hintText: 'Registration Number'),
              const _CustomInputField(hintText: 'Seat'),
              const _CustomInputField(hintText: 'Features'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Navigate to RcBookScreen
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const RcBookScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 15,
                  ),
                ),
                child: const Text(
                  'Add RC Book',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom reusable input field widget
class _CustomInputField extends StatelessWidget {
  final String hintText;
  const _CustomInputField({required this.hintText, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: hintText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        ),
      ),
    );
  }
}
*/