import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  _NotificationSettingsScreenState createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  // Toggle switches state
  bool isPublishedRideEnabled = false;
  bool isRideConfirmationEnabled = false;
  bool isRideMatchSuggestionEnabled = false;
  bool isRideRecurringEnabled = false;
  bool isRideCreationEnabled = false;
  bool isRouteGroupSuggestionEnabled = false;
  bool isLocationUpdateSuggestionEnabled = false;
  bool isRideRequestedEnabled = false;
  bool isRentRequestEnabled = false;
  bool isRentApprovalEnabled = false;
  bool isDoNotDisturbEnabled = false;

  // Do Not Disturb Period
  TimeOfDay? fromTime = TimeOfDay(hour: 20, minute: 0);
  TimeOfDay? toTime = TimeOfDay(hour: 22, minute: 0);

  // Function to pick time
  Future<void> _pickTime(BuildContext context, bool isFrom) async {
    TimeOfDay? selectedTime = await showTimePicker(
      context: context,
      initialTime: isFrom ? fromTime! : toTime!,
    );
    if (selectedTime != null) {
      setState(() {
        if (isFrom) {
          fromTime = selectedTime;
        } else {
          toTime = selectedTime;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            Expanded(
              child: Text(
                'Notification Settings',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSwitchTile("Published Ride", isPublishedRideEnabled, (value) {
              setState(() {
                isPublishedRideEnabled = value;
              });
            }),
            _buildSwitchTile("Ride Confirmation", isRideConfirmationEnabled,
                (value) {
              setState(() {
                isRideConfirmationEnabled = value;
              });
            }),
            _buildSwitchTile(
                "Ride Match Suggestion", isRideMatchSuggestionEnabled, (value) {
              setState(() {
                isRideMatchSuggestionEnabled = value;
              });
            }),
            _buildSwitchTile("Ride Recurring", isRideRecurringEnabled, (value) {
              setState(() {
                isRideRecurringEnabled = value;
              });
            }),
            _buildSwitchTile("Ride Creation", isRideCreationEnabled, (value) {
              setState(() {
                isRideCreationEnabled = value;
              });
            }),
            _buildSwitchTile(
                "Route Group Suggestion", isRouteGroupSuggestionEnabled,
                (value) {
              setState(() {
                isRouteGroupSuggestionEnabled = value;
              });
            }),
            _buildSwitchTile(
                "Location Update Suggestion", isLocationUpdateSuggestionEnabled,
                (value) {
              setState(() {
                isLocationUpdateSuggestionEnabled = value;
              });
            }),
            _buildSwitchTile("Ride Requested", isRideRequestedEnabled, (value) {
              setState(() {
                isRideRequestedEnabled = value;
              });
            }),
            _buildSwitchTile("Rent Request", isRentRequestEnabled, (value) {
              setState(() {
                isRentRequestEnabled = value;
              });
            }),
            _buildSwitchTile("Rent Approval", isRentApprovalEnabled, (value) {
              setState(() {
                isRentApprovalEnabled = value;
              });
            }),
            _buildSwitchTile("Do not Disturb", isDoNotDisturbEnabled, (value) {
              setState(() {
                isDoNotDisturbEnabled = value;
              });
            }),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Do not Disturb Period",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Column(
                    children: [
                      Row(
                        children: [
                          TextButton(
                            onPressed: () => _pickTime(context, true),
                            child: Text("From: ${fromTime?.format(context)}"),
                          ),
                          TextButton(
                            onPressed: () => _pickTime(context, false),
                            child: Text("To: ${toTime?.format(context)}"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Notification Tone",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      // Functionality for Notification Tone Picker
                    },
                    child: Text("Path url"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget to create a switch tile
  Widget _buildSwitchTile(
      String title, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      title: Text(
        title,
        style: TextStyle(fontSize: 16),
      ),
      value: value,
      onChanged: onChanged,
    );
  }
}
