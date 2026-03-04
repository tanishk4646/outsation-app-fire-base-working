// import 'package:flutter/material.dart';
//
// // Import the LoginScreen
// import 'login_screen.dart';
//
// import '../services/auth-service.dart';
//
// class CreateAccountScreen extends StatefulWidget {
//   const CreateAccountScreen({super.key});
//
//   @override
//   _CreateAccountScreenState createState() => _CreateAccountScreenState();
// }
//
// class _CreateAccountScreenState extends State<CreateAccountScreen> {
//   final TextEditingController _firstNameController = TextEditingController();
//   final TextEditingController _lastNameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _phoneNumberController = TextEditingController();
//   final TextEditingController _dateOfBirthController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController =
//       TextEditingController();
//
//   bool _isPasswordObscure = true; // For password visibility toggle
//   bool _isConfirmPasswordObscure = true;
//
//   void _createAccount(BuildContext context) async {
//     final AuthService authService = AuthService();
//
//     // Validate password confirmation
//     if (_passwordController.text != _confirmPasswordController.text) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Passwords do not match.")),
//       );
//       return;
//     }
//
//     // Call signup method
//     final bool isSuccess = await authService.signup(
//       firstName: _firstNameController.text.trim(),
//       lastName: _lastNameController.text.trim(),
//       email: _emailController.text.trim(),
//       phoneNumber: _phoneNumberController.text.trim(),
//       dateOfBirth: _dateOfBirthController.text.trim(),
//       password: _passwordController.text,
//     );
//
//     if (isSuccess) {
//       // Show success message
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Signup successful! Please log in.")),
//       );
//
//       // Navigate to login page
//       Future.delayed(Duration(seconds: 2), () {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => LoginScreen()),
//         );
//       });
//     } else {
//       // Show error message
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Signup failed. Please try again.")),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "Create your account",
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),
//               SizedBox(height: 20),
//               _buildTextField(
//                   controller: _firstNameController, label: "First Name"),
//               _buildTextField(
//                   controller: _lastNameController, label: "Last Name"),
//               _buildTextField(controller: _emailController, label: "Email"),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 3,
//                     child: _buildTextField(
//                         controller: _phoneNumberController,
//                         label: "Phone Number"),
//                   ),
//                   SizedBox(width: 10),
//                   Expanded(
//                     flex: 1,
//                     child: ElevatedButton(
//                       onPressed: () {},
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.green,
//                       ),
//                       child: Text("Verify"),
//                     ),
//                   ),
//                 ],
//               ),
//               _buildTextField(
//                   controller: _dateOfBirthController,
//                   label: "Date of Birth (YYYY-MM-DD)"),
//               _buildTextField(
//                 controller: _passwordController,
//                 label: "Enter Password",
//                 obscureText: _isPasswordObscure,
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     _isPasswordObscure
//                         ? Icons.visibility_off
//                         : Icons.visibility,
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _isPasswordObscure = !_isPasswordObscure;
//                     });
//                   },
//                 ),
//               ),
//               _buildTextField(
//                 controller: _confirmPasswordController,
//                 label: "Confirm Password",
//                 obscureText: _isConfirmPasswordObscure,
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     _isConfirmPasswordObscure
//                         ? Icons.visibility_off
//                         : Icons.visibility,
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _isConfirmPasswordObscure = !_isConfirmPasswordObscure;
//                     });
//                   },
//                 ),
//               ),
//               Row(
//                 children: [
//                   Checkbox(
//                     value: false,
//                     onChanged: (value) {},
//                   ),
//                   Text("By signing up you accept the "),
//                   GestureDetector(
//                     onTap: () {
//                       // Handle T&C navigation
//                     },
//                     child: Text(
//                       "Terms & conditions",
//                       style: TextStyle(color: Colors.blue),
//                     ),
//                   ),
//                 ],
//               ),
//               Center(
//                 child: ElevatedButton(
//                   onPressed: () => _createAccount(context),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.yellow[700],
//                     padding:
//                         EdgeInsets.symmetric(horizontal: 50.0, vertical: 10.0),
//                   ),
//                   child: Text(
//                     "Create Account",
//                     style: TextStyle(fontSize: 18),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 20),
//               Center(
//                 child: Text(
//                   "Sign up with",
//                   style: TextStyle(color: Colors.grey),
//                 ),
//               ),
//               SizedBox(height: 10),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   _buildSocialButton('assets/images/google.png', () {}),
//                   SizedBox(width: 20),
//                   _buildSocialButton('assets/images/facebook.png', () {}),
//                   SizedBox(width: 20),
//                   _buildSocialButton('assets/images/linkedin.png', () {}),
//                 ],
//               ),
//               SizedBox(height: 20),
//               Center(
//                 child: GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => LoginScreen()),
//                     );
//                   },
//                   child: Text.rich(
//                     TextSpan(
//                       text: "Already have an account? ",
//                       children: [
//                         TextSpan(
//                           text: "Log in",
//                           style: TextStyle(color: Colors.blue),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     IconButton? suffixIcon,
//     bool obscureText = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10.0),
//       child: TextField(
//         controller: controller,
//         obscureText: obscureText,
//         decoration: InputDecoration(
//           labelText: label,
//           suffixIcon: suffixIcon,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.0),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSocialButton(String imagePath, VoidCallback onPressed) {
//     return GestureDetector(
//       onTap: onPressed,
//       child: Image.asset(
//         imagePath,
//         width: 40,
//         height: 40,
//       ),
//     );
//   }
// }



// //otp
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'login_screen.dart';
// import '../services/auth-service.dart';
//
// class CreateAccountScreen extends StatefulWidget {
//   const CreateAccountScreen({super.key});
//
//   @override
//   _CreateAccountScreenState createState() => _CreateAccountScreenState();
// }
//
// class _CreateAccountScreenState extends State<CreateAccountScreen> {
//   final TextEditingController _firstNameController = TextEditingController();
//   final TextEditingController _lastNameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _phoneNumberController = TextEditingController(text: "+91");
//   final TextEditingController _dateOfBirthController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController = TextEditingController();
//   final TextEditingController _otpController = TextEditingController();
//
//   bool _isPasswordObscure = true;
//   bool _isConfirmPasswordObscure = true;
//   String? _verificationId;
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   void _sendOTP() async {
//     String phone = _phoneNumberController.text.trim();
//     if (!phone.startsWith("+91")) {
//       phone = "+91" + phone;
//     }
//
//     await _auth.verifyPhoneNumber(
//       phoneNumber: phone,
//       verificationCompleted: (PhoneAuthCredential credential) async {
//         await _auth.signInWithCredential(credential);
//       },
//       verificationFailed: (FirebaseAuthException e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Verification Failed: ${e.message}")),
//         );
//       },
//       codeSent: (String verificationId, int? resendToken) {
//         setState(() {
//           _verificationId = verificationId;
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("OTP Sent Successfully")),
//         );
//       },
//       codeAutoRetrievalTimeout: (String verificationId) {},
//     );
//   }
//
//   void _verifyOTP() async {
//     if (_verificationId == null) return;
//     try {
//       PhoneAuthCredential credential = PhoneAuthProvider.credential(
//         verificationId: _verificationId!,
//         smsCode: _otpController.text.trim(),
//       );
//       await _auth.signInWithCredential(credential);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("OTP Verified Successfully")),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Invalid OTP")),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "Create your account",
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
//               ),
//               SizedBox(height: 20),
//               _buildTextField(controller: _firstNameController, label: "First Name"),
//               _buildTextField(controller: _lastNameController, label: "Last Name"),
//               _buildTextField(controller: _emailController, label: "Email"),
//               Row(
//                 children: [
//                   Expanded(
//                     flex: 3,
//                     child: _buildTextField(controller: _phoneNumberController, label: "Phone Number"),
//                   ),
//                   SizedBox(width: 10),
//                   Expanded(
//                     flex: 1,
//                     child: ElevatedButton(
//                       onPressed: _sendOTP,
//                       style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
//                       child: Text("Send OTP"),
//                     ),
//                   ),
//                 ],
//               ),
//               _buildTextField(controller: _otpController, label: "Enter OTP"),
//               Center(
//                 child: ElevatedButton(
//                   onPressed: _verifyOTP,
//                   style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
//                   child: Text("Verify OTP"),
//                 ),
//               ),
//               SizedBox(height: 20),
//               Center(
//                 child: GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => LoginScreen()),
//                     );
//                   },
//                   child: Text.rich(
//                     TextSpan(
//                       text: "Already have an account? ",
//                       children: [
//                         TextSpan(
//                           text: "Log in",
//                           style: TextStyle(color: Colors.blue),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10.0),
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
//         ),
//       ),
//     );
//   }
// }

//otp new
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// Import the LoginScreen
import 'login_screen.dart';

import '../services/auth-service.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  _CreateAccountScreenState createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController(text: "+91");
  final TextEditingController _dateOfBirthController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _confirmPasswordController =
  TextEditingController();
  String? _verificationId;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool _isPasswordObscure = true; // For password visibility toggle
  bool _isConfirmPasswordObscure = true;

  void _createAccount(BuildContext context) async {
    final AuthService authService = AuthService();

    // Validate password confirmation
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Passwords do not match.")),
      );
      return;
    }

    // Call signup method
    final bool isSuccess = await authService.signup(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      email: _emailController.text.trim(),
      phoneNumber: _phoneNumberController.text.trim(),
      dateOfBirth: _dateOfBirthController.text.trim(),
      password: _passwordController.text,
    );

    if (isSuccess) {
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signup successful! Please log in.")),
      );

      // Navigate to login page
      Future.delayed(Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      });
    } else {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signup failed. Please try again.")),
      );
    }
  }

  void _sendOTP() async {
    String phone = _phoneNumberController.text.trim();
    if (!phone.startsWith("+91")) {
      phone = "+91" + phone;
    }

    await _auth.verifyPhoneNumber(
      phoneNumber: phone,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Verification Failed: ${e.message}")),
        );
      },
      codeSent: (String verificationId, int? resendToken) {
        setState(() {
          _verificationId = verificationId;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("OTP Sent Successfully")),
        );
      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );
  }

  void _verifyOTP() async {
    if (_verificationId == null) return;
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: _otpController.text.trim(),
      );
      await _auth.signInWithCredential(credential);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("OTP Verified Successfully")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid OTP")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Create your account",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20),
              _buildTextField(
                  controller: _firstNameController, label: "First Name"),
              _buildTextField(
                  controller: _lastNameController, label: "Last Name"),
              _buildTextField(controller: _emailController, label: "Email"),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: _buildTextField(controller: _phoneNumberController, label: "Phone Number"),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: ElevatedButton(
                      onPressed: _sendOTP,
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      child: Text("Send OTP"),
                    ),
                  ),
                ],
              ),
              _buildTextField(controller: _otpController, label: "Enter OTP"),
              Center(
                child: ElevatedButton(
                  onPressed: _verifyOTP,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: Text("Verify OTP"),
                ),
              ),
              _buildTextField(
                  controller: _dateOfBirthController,
                  label: "Date of Birth (YYYY-MM-DD)"),
              _buildTextField(
                controller: _passwordController,
                label: "Enter Password",
                obscureText: _isPasswordObscure,
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordObscure
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordObscure = !_isPasswordObscure;
                    });
                  },
                ),
              ),
              _buildTextField(
                controller: _confirmPasswordController,
                label: "Confirm Password",
                obscureText: _isConfirmPasswordObscure,
                suffixIcon: IconButton(
                  icon: Icon(
                    _isConfirmPasswordObscure
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _isConfirmPasswordObscure = !_isConfirmPasswordObscure;
                    });
                  },
                ),
              ),
              Row(
                children: [
                  Checkbox(
                    value: false,
                    onChanged: (value) {},
                  ),
                  Text("By signing up you accept the "),
                  GestureDetector(
                    onTap: () {
                      // Handle T&C navigation
                    },
                    child: Text(
                      "Terms & conditions",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () => _createAccount(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow[700],
                    padding:
                    EdgeInsets.symmetric(horizontal: 50.0, vertical: 10.0),
                  ),
                  child: Text(
                    "Create Account",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  "Sign up with",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialButton('assets/images/google.png', () {}),
                  SizedBox(width: 20),
                  _buildSocialButton('assets/images/facebook.png', () {}),
                  SizedBox(width: 20),
                  _buildSocialButton('assets/images/linkedin.png', () {}),
                ],
              ),
              SizedBox(height: 20),
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child: Text.rich(
                    TextSpan(
                      text: "Already have an account? ",
                      children: [
                        TextSpan(
                          text: "Log in",
                          style: TextStyle(color: Colors.blue),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    IconButton? suffixIcon,
    bool obscureText = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(String imagePath, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Image.asset(
        imagePath,
        width: 40,
        height: 40,
      ),
    );
  }
}