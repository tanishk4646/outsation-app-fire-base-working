// import 'package:flutter/material.dart';

// import '../services/auth-service.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final AuthService _authService = AuthService();
//   bool _isLoading = false;
//   String _errorMessage = '';
//   bool _obscureText = true; // Added to manage password visibility

//   void _login() async {
//     setState(() {
//       _isLoading = true;
//       _errorMessage = '';
//     });

//     try {
//       bool success = await _authService.login(
//           _emailController.text.trim(), _passwordController.text);

//       if (success) {
//         // Navigate to home screen
//         Navigator.pushReplacementNamed(context, '/home');
//       } else {
//         setState(() {
//           _errorMessage = 'Invalid email or password';
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _errorMessage = 'Login failed. Please try again.';
//       });
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             // Email Input Field
//             TextField(
//               controller: _emailController,
//               decoration: InputDecoration(
//                 labelText: "Your Email",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20.0),

//             // Password Input Field
//             TextField(
//               controller: _passwordController,
//               obscureText: _obscureText, // Toggle visibility using this state
//               decoration: InputDecoration(
//                 labelText: "Password",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                 ),
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     _obscureText ? Icons.visibility_off : Icons.visibility,
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _obscureText =
//                           !_obscureText; // Toggle password visibility
//                     });
//                   },
//                 ),
//               ),
//             ),

//             // Error Message Display
//             if (_errorMessage.isNotEmpty)
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 10.0),
//                 child: Text(
//                   _errorMessage,
//                   style: const TextStyle(
//                     color: Colors.red,
//                     fontSize: 14.0,
//                   ),
//                 ),
//               ),

//             // Log In Button with Loading State
//             ElevatedButton(
//               onPressed: _isLoading ? null : _login,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.yellow,
//                 padding: const EdgeInsets.symmetric(vertical: 12.0),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                 ),
//               ),
//               child: _isLoading
//                   ? const CircularProgressIndicator(color: Colors.black)
//                   : const Center(
//                       child: Text(
//                         "LOG IN",
//                         style: TextStyle(
//                           fontSize: 16.0,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//working no prompts tanishk ch
import 'package:flutter/material.dart';
import '../services/auth-service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  bool _isLoading = false;
  String _errorMessage = '';
  bool _obscureText = true;

  void _login() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    //   try {
    //     bool success = await _authService.login(
    //         _emailController.text.trim(), _passwordController.text);
    //
    //     if (success) {
    //       // Navigate to home screen
    //       Navigator.pushReplacementNamed(context, '/home');
    //     } else {
    //       setState(() {
    //         _errorMessage = 'Invalid email or password';
    //       });
    //     }
    //   } catch (e) {
    //     setState(() {
    //       _errorMessage = 'Login failed. Please try again.';
    //     });
    //   } finally {
    //     setState(() {
    //       _isLoading = false;
    //     });
    //   }
    // }
    try {
      bool success = await _authService.login(
          _emailController.text.trim(), _passwordController.text);

      if (success) {
        // Navigate to home screen
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        setState(() {
          _errorMessage = 'Invalid email or password';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Login failed. Please try again.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 50.0),
            // App Name
            const Text(
              "APP NAME",
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20.0),
            // Welcome Text
            const Text(
              "Welcome Back!",
              style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 30.0),
            // Email Input Field
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: "Your Email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            // Password Input Field
            TextField(
              controller: _passwordController,
              obscureText: _obscureText,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 10.0),
            // Forgot Password
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  // Handle forgot password action
                },
                child: const Text(
                  "Forgot Password?",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            // Log In Button with Loading State
            ElevatedButton(
              onPressed: _isLoading ? null : _login,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow,
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.black)
                  : const Center(
                      child: Text(
                        "LOG IN",
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
            ),
            const SizedBox(height: 20.0),
            // Create Account Section
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have account? "),
                GestureDetector(
                  onTap: () {
                    // Navigate to Create Account Screen
                    Navigator.pushNamed(context, '/create');
                  },
                  child: const Text(
                    "Create Now",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            // const SizedBox(height: 30.0),
            // // Sign Up with Social Media
            // const Text("Sign up with"),
            // const SizedBox(height: 10.0),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     IconButton(
            //       onPressed: () {
            //         // Handle Google sign-up
            //       },
            //       icon: Image.asset(
            //           'assets/images/google_icon.png.png'), // Replace with your Google icon
            //       iconSize: 20.0,
            //     ),
            //     const SizedBox(width: 05.0),
            //     IconButton(
            //       onPressed: () {
            //         // Handle Facebook sign-up
            //       },
            //       icon: Image.asset(
            //           'assets/images/facebook.png'), // Replace with your Facebook icon
            //       iconSize: 40.0,
            //     ),
            //     const SizedBox(width: 20.0),
            //     IconButton(
            //       onPressed: () {
            //         // Handle LinkedIn sign-up
            //       },
            //       icon: Image.asset(
            //           'assets/images/apple.png'), // Replace with your LinkedIn icon
            //       iconSize: 40.0,
            //     ),
            //   ],
            // ),
            // const SizedBox(height: 20.0),
            // // Terms and Conditions
            // GestureDetector(
            //   onTap: () {
            //     // Show Terms & Conditions
            //   },
            //   child: const Text(
            //     "Terms & Conditions",
            //     style: TextStyle(
            //       color: Colors.grey,
            //       fontSize: 12.0,
            //       decoration: TextDecoration.underline,
            //     ),
            //   ),
            // ),
            // const SizedBox(height: 20.0),
            const SizedBox(height: 30.0),
// Sign Up with Social Media
            const Text("Sign up with"),
            const SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Google Icon
                GestureDetector(
                  onTap: () {
                    // Handle Google sign-up
                  },
                  child: Container(
                    width: 40.0, // Standardized width
                    height: 40.0, // Standardized height
                    padding: const EdgeInsets.all(5.0), // Add padding if needed
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      'assets/images/google_icon.png.png', // Replace with your Google icon path
                      fit: BoxFit.contain, // Ensure image scales properly
                    ),
                  ),
                ),
                const SizedBox(width: 15.0), // Add space between icons

                // Facebook Icon
                GestureDetector(
                  onTap: () {
                    // Handle Facebook sign-up
                  },
                  child: Container(
                    width: 40.0,
                    height: 40.0,
                    padding: const EdgeInsets.all(5.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      'assets/images/facebook.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(width: 15.0),

                // Apple Icon
                GestureDetector(
                  onTap: () {
                    // Handle LinkedIn sign-up
                  },
                  child: Container(
                    width: 40.0,
                    height: 40.0,
                    padding: const EdgeInsets.all(5.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      'assets/images/apple.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
// Terms and Conditions
            GestureDetector(
              onTap: () {
                // Show Terms & Conditions
              },
              child: const Text(
                "Terms & Conditions",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12.0,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            const SizedBox(height: 20.0),
          ],
        ),
      ),
    );
  }
}







//
// import 'package:flutter/material.dart';
// import '../services/auth-service.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final AuthService _authService = AuthService();
//   bool _isLoading = false;
//   String _errorMessage = '';
//   bool _obscureText = true; // Added to manage password visibility
//
//   void _login() async {
//     setState(() {
//       _isLoading = true;
//       _errorMessage = '';
//     });
//
//     try {
//       bool success = await _authService.login(
//           _emailController.text.trim(), _passwordController.text);
//
//       if (success) {
//         // Navigate to home screen
//         Navigator.pushReplacementNamed(context, '/home');
//       } else {
//         setState(() {
//           _errorMessage = 'Incorrect password. Please try again.';
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _errorMessage = 'Login failed. Please try again.';
//       });
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             // Email Input Field
//             TextField(
//               controller: _emailController,
//               decoration: InputDecoration(
//                 labelText: "Your Email",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20.0),
//
//             // Password Input Field
//             TextField(
//               controller: _passwordController,
//               obscureText: _obscureText, // Toggle visibility using this state
//               decoration: InputDecoration(
//                 labelText: "Password",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                 ),
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     _obscureText ? Icons.visibility_off : Icons.visibility,
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _obscureText =
//                       !_obscureText; // Toggle password visibility
//                     });
//                   },
//                 ),
//               ),
//             ),
//
//             // Error Message Display
//             if (_errorMessage.isNotEmpty)
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 10.0),
//                 child: Text(
//                   _errorMessage,
//                   style: const TextStyle(
//                     color: Colors.red,
//                     fontSize: 14.0,
//                   ),
//                 ),
//               ),
//
//             // Log In Button with Loading State
//             ElevatedButton(
//               onPressed: _isLoading ? null : _login,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.yellow,
//                 padding: const EdgeInsets.symmetric(vertical: 12.0),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                 ),
//               ),
//               child: _isLoading
//                   ? const CircularProgressIndicator(color: Colors.black)
//                   : const Center(
//                 child: Text(
//                   "LOG IN",
//                   style: TextStyle(
//                     fontSize: 16.0,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }






/*
//working with prompts
import 'package:flutter/material.dart';
import '../services/auth-service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  bool _isLoading = false;
  String _errorMessage = '';
  bool _obscureText = true;

  void _login() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      bool success = await _authService.login(
          _emailController.text.trim(), _passwordController.text);

      if (success) {
        // Navigate to home screen
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        setState(() {
          _errorMessage = 'Invalid email or password';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Login failed. Please try again.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 50.0),
            // App Name
            const Text(
              "APP NAME",
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20.0),
            // Welcome Text
            const Text(
              "Welcome Back!",
              style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 30.0),
            // Email Input Field
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: "Your Email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            // Password Input Field
            TextField(
              controller: _passwordController,
              obscureText: _obscureText,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 10.0),
            //error message display
            if (_errorMessage.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Text(
                  _errorMessage,
                  style: const TextStyle(color: Colors.red, fontSize: 14.0),
                ),
              ),

            // Forgot Password
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  // Handle forgot password action
                },
                child: const Text(
                  "Forgot Password?",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            // Log In Button with Loading State
            ElevatedButton(
              onPressed: _isLoading ? null : _login,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow,
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.black)
                  : const Center(
                child: Text(
                  "LOG IN",
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            // Create Account Section
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have account? "),
                GestureDetector(
                  onTap: () {
                    // Navigate to Create Account Screen
                    Navigator.pushNamed(context, '/create');
                  },
                  child: const Text(
                    "Create Now",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30.0),
            // Sign Up with Social Media
            const Text("Sign up with"),
            const SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    // Handle Google sign-up
                  },
                  icon: Image.asset(
                      'images/google_icon.png'), // Replace with your Google icon
                  iconSize: 40.0,
                ),
                const SizedBox(width: 20.0),
                IconButton(
                  onPressed: () {
                    // Handle Facebook sign-up
                  },
                  icon: Image.asset(
                      'assets/facebook_icon.png'), // Replace with your Facebook icon
                  iconSize: 40.0,
                ),
                const SizedBox(width: 20.0),
                IconButton(
                  onPressed: () {
                    // Handle LinkedIn sign-up
                  },
                  icon: Image.asset(
                      'assets/linkedin_icon.png'), // Replace with your LinkedIn icon
                  iconSize: 40.0,
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            // Terms and Conditions
            GestureDetector(
              onTap: () {
                // Show Terms & Conditions
              },
              child: const Text(
                "Terms & Conditions",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12.0,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            const SizedBox(height: 20.0),
          ],
        ),
      ),
    );
  }
}

 */