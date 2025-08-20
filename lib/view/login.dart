import 'package:firebase_auth/firebase_auth.dart';
import 'package:fit_good/view/forgotpassword.dart';
import 'package:fit_good/view/registration.dart';
import 'package:fit_good/view/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController usernameCtrlr = TextEditingController();
  final TextEditingController passwordCtrlr = TextEditingController();

  bool _obscureText = true;
  bool _isLoading = false;
  bool _isGoogleLoading = false;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// **🔹 Google Sign-In Method**
  Future<void> signInWithGoogle() async {
    setState(() => _isGoogleLoading = true);
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        setState(() => _isGoogleLoading = false);
        return;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await _auth.signInWithCredential(credential);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
    } catch (e) {
      _showSnackBar("Google Sign-In failed: ${e.toString()}");
    } finally {
      setState(() => _isGoogleLoading = false);
    }
  }

  /// **🔹 Email & Password Login**
  Future<void> _login() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      await _auth.signInWithEmailAndPassword(
        email: usernameCtrlr.text.trim(),
        password: passwordCtrlr.text.trim(),
      );
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
    } on FirebaseAuthException catch (e) {
      _showSnackBar(e.message ?? "Login failed.");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  /// **🔹 Show Snackbar**
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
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
            color: const Color(0xfff43b3b),
            width: MediaQuery.of(context).size.width - 50,
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Login to Explore", style: GoogleFonts.sigmar(fontSize: 20, color: Colors.black)),
                  const SizedBox(height: 24),

                  /// **Username Field**
                  TextFormField(
                    controller: usernameCtrlr,
                    decoration: const InputDecoration(
                      fillColor: Color(0x7bffffff),
                      filled: true,
                      border: OutlineInputBorder(),
                      hintText: "Email",
                      labelText: "Email",
                    ),
                    validator: (v) => v!.isEmpty ? "Enter your email" : null,
                  ),
                  const SizedBox(height: 10),

                  /// **Password Field**
                  TextFormField(
                    controller: passwordCtrlr,
                    obscureText: _obscureText,
                    decoration: InputDecoration(
                      fillColor: const Color(0x7bffffff),
                      filled: true,
                      border: const OutlineInputBorder(),
                      hintText: "Password",
                      labelText: "Password",
                      suffixIcon: IconButton(
                        icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => _obscureText = !_obscureText),
                      ),
                    ),
                    validator: (v) => v!.isEmpty ? "Enter your password" : null,
                  ),
                  const SizedBox(height: 10),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordScreen())),
                      child: const Text("Forgot Password?", style: TextStyle(color: Colors.white)),
                    ),
                  ),

                  /// **🔹 Login Button**
                  SizedBox(
                    width: double.maxFinite,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _login,
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("Login"),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                      ),
                    ),
                  ),

                  /// **🔹 Google Sign-In Button**
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.maxFinite,
                    child: ElevatedButton.icon(
                      onPressed: _isGoogleLoading ? null : signInWithGoogle,
                      icon: _isGoogleLoading
                          ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.black))
                          : Image.asset("assets/images/googlelogo.jpg", height: 24),
                      label: const Text("Sign in with Google"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                      ),
                    ),
                  ),

                  /// **🔹 Register Section**
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?", style: TextStyle(color: Color(0xa9ffffff))),
                      TextButton(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Register())),
                        child: const Text("Register?", style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}