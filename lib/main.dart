//firebase otp
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:outstation_app/screens/Home/Profile/Documentselection/aadhar_screen.dart';
import 'package:outstation_app/screens/Home/Profile/Documentselection/driving_license_screen.dart';
import 'package:outstation_app/screens/Home/Profile/Documentselection/pancard_screen.dart';
import 'package:outstation_app/screens/Home/Profile/Documentselection/passport_screen.dart';
import 'package:outstation_app/screens/Home/Profile/Documentselection/rc_book_screen.dart';
import 'package:outstation_app/screens/Home/Profile/document_selection_screen.dart';
import 'screens/Home/Chats/chat_screen.dart';
import 'screens/Home/Publish/final_publish.dart';
import 'screens/Home/Publish/publish_date_time.dart';
import 'screens/Home/Publish/publish_passengers_count.dart';
import 'screens/Home/Publish/publish_return.dart';
import 'screens/Home/Publish/publish_set_price.dart';
import 'screens/Home/Publish/quick_booking.dart';
import 'screens/Home/Publish/publish_select_vehicle.dart';
import 'screens/Home/Search/list_rides.dart';
import 'screens/Home/Search/ride_booked.dart';
import 'screens/Home/Search/select_transport.dart';
import 'screens/Home/Settings/data_protection.dart';
import 'screens/Home/Settings/help.dart';
import 'screens/Home/Settings/settings_page.dart';
import 'screens/Home/Your Rides/edit_publish.dart';
import 'screens/Home/Your Rides/iternary_details.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/Home/home_page.dart';
import 'package:outstation_app/screens/create_account_screen.dart';
import 'screens/Home/Profile/profile_screen.dart';
import 'screens/Home/Profile/ProfileDetails/user_profile_screen.dart';
import 'screens/Home/Notification/notification_screen.dart';
import 'screens/Home/Notification/notification_settings_screen.dart';
import 'screens/Home/Notification/notification_delete.dart';
//import 'screens/Home/Chats/chats.dart';
import 'screens/Home/Publish/drop_screen.dart';
//import 'screens/upload_profile_picture_screen.dart'
//import 'screens/user_profile_picture.dart';
import 'screens/Home/Publish/ride_published_screen.dart';
import 'screens/Home/Your Rides/your_rides_screen.dart';
//import 'screens/Home/Your Rides/ride_plan.dart';
import 'screens/Home/Your Rides/online_publication.dart';

//settings

// void main() {
//   runApp(MyApp());
// }
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: FirebaseOptions(
          apiKey: "AIzaSyDofX6FFSbCZuPp5e3mvwjqwYJ0hPnpGEw",
          appId: "1:42583818636:android:d1428b19cf2d9713ae56a9",
          messagingSenderId: "42583818636",
          projectId: "outstation-otp"));
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Your App Name',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Set the Splash Screen as the initial screen
      home: SplashScreen(),

      routes: {
        '/create': (context) => CreateAccountScreen(),
        '/login': (context) => LoginScreen(),
        '/home': (context) => HomePage(),

        '/profile': (context) => ProfileScreen(),
        '/userprofile': (context) => UserProfileScreen(),
        //'/uploadprofile': (context) => UploadProfilePictureScreen(),
        '/notification': (context) => NotificationScreen(),
        '/notificationsettings': (context) => NotificationSettingsScreen(),
        '/notificationdelete': (context) => NotificationDeleteScreen(),
        '/govtid': (context) => DocumentSelectionPage(),
        '/passportUpload': (context) => PassportScreen(),
        '/aadhaarUpload': (context) => AadharScreen(),
        '/panCardUpload': (context) => PancardScreen(),
        '/drivingLicenceUpload': (context) => DrivingLicenseScreen(),
        '/rcBookUpload': (context) => RcBookScreen(),
        //'/chats': (context) => ChatScreen(),
        '/selectvehicle': (context) => PublishSelectVehicle(),
        '/create_ride': (context) => PublishRideScreen(
            selectedVehicle: ModalRoute.of(context)?.settings.arguments
                as Map<String, dynamic>),

        //'/profilepicture': (context) => PictureScreen(),
        '/publish_date_time': (context) => DateTimePickerScreen(),
        '/publish_passengers_count': (context) => PassengerSelectionScreen(),
        '/quick_booking': (context) => QuickBookingScreen(),
        '/publish_set_price': (context) => PricePerSeatScreen(),
        '/publish_return': (context) => ReturnRideScreen(),
        //AddRideDetailsScreen
        '/final_publish': (context) => AddRideDetailsScreen(),
        '/ridepublished': (context) => RidePublishedScreen(),
        '/yourrides': (context) => YourRidesScreen(),
        //'/rideplan': (context) => RidePlanScreen(),
        '/edit_publish': (context) => EditRideScreen(
              routeId: '',
              hasBookings: false,
            ),

        '/ride_details': (context) {
          final args = ModalRoute.of(context)!.settings.arguments
              as Map<String, dynamic>;
          return RideOfferScreen(rideId: args['rideId']);
        },
        '/online_publication': (context) => RideOfferScreen(
              rideId: '',
            ),
        '/iternary_details': (context) => EditTripDetails(
              tripId: '',
            ),
        '/list_rides': (context) => const RideListScreen(),
        '/select_transport': (context) => const TransportSelectionScreen(),
        '/ride_booked': (context) => RideBookedScreen(),
        '/settings': (context) => SettingsPage(),
        '/help': (context) => const HelpScreen(),
        '/data_protection': (context) => const DataProtectionScreen(),
        '/chat_screen': (context) => ChatScreen(receiverId: '',),
      },
    );
  }
}
