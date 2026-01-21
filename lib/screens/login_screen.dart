import 'package:flutter/material.dart';
import '../services/google_auth_service.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1C), // Dark background
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Cricket Icon
                Icon(Icons.sports_cricket, size: 80, color: Colors.white),
                const SizedBox(height: 24),

                // Welcome Text
                const Text(
                  "Welcome to Cricket Live",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // Google Sign-In Button
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: Image.asset(
                    'assets/images/google_logo.png', // Google logo image in assets
                    height: 24,
                  ),
                  label: const Text("Continue with Google"),
                  onPressed: () async {

                    // Navigator.pushReplacement(
                    // //     context,
                    // //     MaterialPageRoute(builder: (_) => const HomeScreen()),
                    // final user = await GoogleAuthService.signInWithGoogle();
                    // if (user != null) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const HomeScreen()),
                      );
                    // }
                  },
                ),

                const SizedBox(height: 16),

                // Use Email instead
                TextButton(
                  onPressed: () {
                    // TODO: Navigate to email login screen
                  },
                  child: const Text(
                    "Use Email instead",
                    style: TextStyle(
                      color: Colors.white70,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
