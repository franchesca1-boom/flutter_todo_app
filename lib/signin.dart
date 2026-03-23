import 'dart:ui'; // 👉 Used for blur effect (BackdropFilter)

import 'package:flutter/material.dart';

// 👉 Import your Todo page (where user goes after signup)
import 'package:flutter_application_1/list.dart';

// 👉 Import login page (for users who already have account)
import 'package:flutter_application_1/login.dart';

// 👉 Import authentication state (to track login)
import 'auth_state.dart';

// 👉 We use StatefulWidget because we need to READ user input
class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

// 👉 This class holds logic + UI
class _SigninState extends State<Signin> {
  // 🔹 Controllers store what user types
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // 🔹 State for password visibility toggle
  bool _obscurePassword = true;

  // 🔹 Function executed when user clicks SIGN UP
  void _signup() {
    // ❗ Check if any field is empty
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _passwordController.text.isEmpty) {
      // 👉 Show message if empty
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please fill all fields")));

      return; // ❗ stop execution
    }

    // ❗ Check if email format is valid
    if (!_isValidEmail(_emailController.text)) {
      // 👉 Show message if email is invalid
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please enter a valid email address")));

      return; // ❗ stop execution
    }

    // ✅ Mark user as logged in
    AuthState.isLoggedIn = true;

    // ✅ Navigate to Todo page and REMOVE signin page from stack
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const TodoPage()),
    );
  }

  // 🔹 Email validation helper
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  @override
  void dispose() {
    // Dispose controllers when page is removed to free memory
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 👉 Scaffold = main page structure
    return Scaffold(
      body: Stack(
        children: [
          // 🌄 BACKGROUND IMAGE
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/background.jpeg'),
                fit: BoxFit.cover, // cover entire screen
              ),
            ),
          ),

          // 🌑 DARK OVERLAY (for readability)
          Container(color: Colors.black.withOpacity(0.3)),

          // 🧾 CENTER CONTENT
          Center(
            child: SingleChildScrollView(
              // allows scrolling if keyboard opens
              child: Padding(
                padding: const EdgeInsets.all(24),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),

                  // ✨ Blur effect (glass UI)
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),

                    child: Container(
                      padding: const EdgeInsets.all(30),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                        ),
                      ),

                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // 🔹 TITLE
                          const Text(
                            "Create Account",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 20),

                          // 🔹 NAME FIELD
                          _inputField(
                            controller:
                                _nameController, // 👉 connect controller
                            hint: "Name",
                            icon: Icons.person,
                          ),

                          const SizedBox(height: 15),

                          // 🔹 EMAIL FIELD
                          _inputField(
                            controller: _emailController,
                            hint: "Email",
                            icon: Icons.email,
                            isEmail: true,
                          ),

                          const SizedBox(height: 15),

                          // 🔹 PASSWORD FIELD
                          _passwordField(
                            controller: _passwordController,
                            hint: "Password",
                            icon: Icons.lock,
                          ),

                          const SizedBox(height: 25),

                          // 🔹 SIGN UP BUTTON
                          SizedBox(
                            width: double.infinity, // full width

                            child: ElevatedButton(
                              // 🔥 THIS CALLS _signup FUNCTION
                              onPressed: _signup,

                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                backgroundColor: Colors.indigoAccent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),

                              child: const Text("Sign Up"),
                            ),
                          ),

                          const SizedBox(height: 20),

                          // 🔹 OR divider
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: Colors.white.withOpacity(0.5),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                  "OR",
                                  style: TextStyle(color: Colors.white70),
                                ),
                              ),
                              Expanded(
                                child: Divider(
                                  color: Colors.white.withOpacity(0.5),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // 🔹 Social signup buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _socialButton("Google", Colors.redAccent),
                              _socialButton("GitHub", Colors.black87),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // 🔹 LOGIN LINK
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Already have an account? ",
                                style: TextStyle(color: Colors.white70),
                              ),
                              GestureDetector(
                                onTap: () {
                                  // 👉 Go to login page
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const LoginPage(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  "Sign In",
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 39, 69, 241),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 REUSABLE INPUT FIELD
  Widget _inputField({
    required TextEditingController controller, // 👉 receives controller
    required String hint,
    required IconData icon,
    bool obscure = false,
    bool isEmail = false,
  }) {
    return TextField(
      controller: controller, // 👉 connects field to controller
      obscureText: obscure, // 👉 hides password if true
      keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.text,

      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white70),

        prefixIcon: Icon(icon, color: Colors.white70),

        filled: true,
        fillColor: Colors.white.withOpacity(0.2),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // 🔹 Custom password field widget with show/hide toggle
  Widget _passwordField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      obscureText: _obscurePassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: Colors.white70),
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
          child: Icon(
            _obscurePassword ? Icons.visibility_off : Icons.visibility,
            color: Colors.white70,
          ),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.2),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // 🔹 REUSABLE SOCIAL BUTTON
  Widget _socialButton(String text, Color color) {
    return ElevatedButton(
      onPressed: () {
        print("$text signup clicked");
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 5,
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
