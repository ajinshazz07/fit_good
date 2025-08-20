import 'package:firebase_auth/firebase_auth.dart';
import 'package:fit_good/view/homescreen.dart';
import 'package:fit_good/view/login.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController usernameCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  final TextEditingController confirmPasswordCtrl = TextEditingController();

  /// **🔹 Register User with Firebase Authentication**
  Future<void> _registerUser() async {
    if (!formKey.currentState!.validate()) return;

    try {
      UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailCtrl.text.trim(),
        password: passwordCtrl.text.trim(),
      );

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registration Successful! Welcome, ${usernameCtrl.text}")),
      );

      // Navigate to HomeScreen after successful registration
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));

    } on FirebaseAuthException catch (e) {
      String errorMsg;
      if (e.code == 'email-already-in-use') {
        errorMsg = "Email is already in use. Please use another email.";
      } else if (e.code == 'weak-password') {
        errorMsg = "Password is too weak. Use at least 6 characters.";
      } else {
        errorMsg = e.message ?? "Something went wrong.";
      }

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMsg)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(image: AssetImage("assets/images/workout.jpg"), fit: BoxFit.cover),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Container(
            height: MediaQuery.of(context).size.height - 200,
            width: MediaQuery.of(context).size.width - 50,
            decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)),
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Register Now",
                    style: GoogleFonts.sigmar(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 24),

                  /// **Username Field**
                  TextFormField(
                    controller: usernameCtrl,
                    decoration: const InputDecoration(
                      fillColor: Color(0x7bffffff),
                      filled: true,
                      border: OutlineInputBorder(),
                      hintText: "Name",
                      labelText: "Name",
                    ),
                    validator: (value) => value!.isEmpty ? "Must fill this field" : null,
                  ),
                  const SizedBox(height: 10),

                  /// **Email Field**
                  TextFormField(
                    controller: emailCtrl,
                    decoration: const InputDecoration(
                      fillColor: Color(0x7bffffff),
                      filled: true,
                      border: OutlineInputBorder(),
                      hintText: "Email",
                      labelText: "Email",
                    ),
                    validator: (value) {
                      if (value!.isEmpty) return "Must fill this field";
                      if (!RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$").hasMatch(value)) {
                        return "Enter a valid email";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),

                  /// **Phone Number Field**
                  TextFormField(
                    keyboardType: TextInputType.phone,
                    controller: phoneCtrl,
                    decoration: const InputDecoration(
                      fillColor: Color(0x7bffffff),
                      filled: true,
                      border: OutlineInputBorder(),
                      hintText: "Phone",
                      labelText: "Phone",
                    ),
                    validator: (value) {
                      if (value!.isEmpty) return "Must fill this field";
                      if (!RegExp(r"^\d{10}$").hasMatch(value)) return "Enter a valid 10-digit phone number";
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),

                  /// **Password Field**
                  TextFormField(
                    controller: passwordCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(
                      fillColor: Color(0x7bffffff),
                      filled: true,
                      border: OutlineInputBorder(),
                      hintText: "Password",
                      labelText: "Password",
                    ),
                    validator: (value) {
                      if (value!.isEmpty) return "Must fill this field";
                      if (value.length < 6) return "Password must be at least 6 characters long";
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),

                  /// **Confirm Password Field**
                  TextFormField(
                    controller: confirmPasswordCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(
                      fillColor: Color(0x7bffffff),
                      filled: true,
                      border: OutlineInputBorder(),
                      hintText: "Confirm Password",
                      labelText: "Confirm Password",
                    ),
                    validator: (value) {
                      if (value!.isEmpty) return "Must fill this field";
                      if (value != passwordCtrl.text) return "Passwords do not match";
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  /// **Register Button**
                  SizedBox(
                    width: double.maxFinite,
                    child: ElevatedButton(
                      onPressed: _registerUser,
                      child: const Text("Register"),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                      ),
                    ),
                  ),

                  /// **Already have an account? Login**
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account?", style: TextStyle(color: Color(0xa9ffffff))),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                          );
                        },
                        child: const Text("Sign in", style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
