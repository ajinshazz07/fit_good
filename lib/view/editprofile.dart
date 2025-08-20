import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'profile.dart'; // Import your user details page

class EditProfile extends StatefulWidget {
  const EditProfile({Key? key}) : super(key: key);

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _altPhoneController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _dateFromController = TextEditingController();
  final TextEditingController _dateToController = TextEditingController();

  // Preferred Body Type Dropdown
  String? _selectedBodyType;
  final List<String> _bodyTypes = ["Slim", "Athletic", "Muscular", "Bulky"];

  @override
  void initState() {
    super.initState();
    _fetchUserDetails();
  }

  void _fetchUserDetails() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (userDoc.exists) {
        setState(() {
          _usernameController.text = userDoc['name'] ?? '';
          _emailController.text = userDoc['email'] ?? '';
          _phoneController.text = userDoc['phone'] ?? '';
          _altPhoneController.text = userDoc['altPhone'] ?? '';
          _weightController.text = userDoc['weight'] ?? '';
          _selectedBodyType = userDoc['bodyType'];
          _dateFromController.text = userDoc['dateFrom'] ?? '';
          _dateToController.text = userDoc['dateTo'] ?? '';
        });
      }
    }
  }

  Future<void> _selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        controller.text = DateFormat('MMMM dd, yyyy').format(pickedDate);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.redAccent.withOpacity(0.1),
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        title: const Text("Edit Profile"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ProfileScreen())),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Profile Picture
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: FirebaseAuth.instance.currentUser?.photoURL != null
                      ? NetworkImage(FirebaseAuth.instance.currentUser!.photoURL!)
                      : AssetImage("assets/default_avatar.png") as ImageProvider,
                ),
              ),
              const SizedBox(height: 20),

              _createTextField(_usernameController, "Full Name", Icons.person),
              _createTextField(_emailController, "Email", Icons.email, isEmail: true),
              _createTextField(_phoneController, "Phone Number", Icons.phone, isPhone: true),
              _createTextField(_altPhoneController, "Alternative Number", Icons.phone_android, isPhone: true),
              _createTextField(_weightController, "Body Weight", Icons.monitor_weight, isNumber: true),

              // Preferred Body Type Dropdown
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: DropdownButtonFormField<String>(
                  value: _selectedBodyType,
                  hint: const Text("Select Body Type"),
                  items: _bodyTypes.map((type) {
                    return DropdownMenuItem(value: type, child: Text(type));
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedBodyType = value;
                    });
                  },
                  decoration: InputDecoration(
                    labelText: "Preferred Body Type",
                    prefixIcon: const Icon(Icons.fitness_center),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    filled: true,
                    fillColor: Colors.grey[900], // Dark background
                  ),
                  dropdownColor: Colors.black, // Dark dropdown menu
                  iconEnabledColor: Colors.white,
                  validator: (value) => value == null ? "Please select a body type" : null,
                ),
              ),

              _createDatePickerField(_dateFromController, "Date From"),
              _createDatePickerField(_dateToController, "Date To"),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    await FirebaseFirestore.instance.collection('users').doc(FirebaseAuth.instance.currentUser?.uid).set({
                      'name': _usernameController.text,
                      'email': _emailController.text,
                      'phone': _phoneController.text,
                      'altPhone': _altPhoneController.text,
                      'weight': _weightController.text,
                      'bodyType': _selectedBodyType,
                      'dateFrom': _dateFromController.text,
                      'dateTo': _dateToController.text,
                      'timestamp': FieldValue.serverTimestamp(),
                    }, SetOptions(merge: true));

                    // Navigate to ProfileScreen after updating
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => ProfileScreen()),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: Colors.redAccent,
                ),
                child: const Text("Update Profile"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _createTextField(
      TextEditingController controller, String label, IconData icon,
      {bool isEmail = false, bool isPhone = false, bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: isEmail
            ? TextInputType.emailAddress
            : isPhone || isNumber
            ? TextInputType.phone
            : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: Colors.white70,
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return "This field is required";
          }
          if (isEmail && !RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
            return "Enter a valid email";
          }
          if (isPhone && !RegExp(r'^[0-9]{10}$').hasMatch(value)) {
            return "Enter a valid 10-digit phone number";
          }
          return null;
        },
      ),
    );
  }

  Widget _createDatePickerField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        onTap: () => _selectDate(context, controller),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.calendar_today),
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: Colors.white70,
        ),
        validator: (value) => value!.isEmpty ? "Please select a date" : null,
      ),
    );
  }
}
