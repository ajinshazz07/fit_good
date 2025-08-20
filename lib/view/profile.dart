import 'dart:io';
import 'package:fit_good/view/editprofile.dart';
import 'package:fit_good/view/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'fadeinup.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker picker = ImagePicker();
  XFile? image;
  User? user = FirebaseAuth.instance.currentUser;

  String userName = "Fetching name...";
  String userEmail = "Fetching email...";
  String? profilePhotoUrl;

  @override
  void initState() {
    super.initState();
    if (user != null) {
      setState(() {
        userName = user!.displayName ?? "No Name Available";
        userEmail = user!.email ?? "No Email Available";
        profilePhotoUrl = user!.photoURL;
      });
    }
  }

  Future<void> editProfilePicture() async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => _buildImagePickerOptions(),
    );
  }

  Widget _buildImagePickerOptions() {
    return Wrap(
      children: [
        _buildListTile(Icons.camera_alt, 'Take a Photo', () => pickImage(ImageSource.camera)),
        _buildListTile(Icons.photo_library, 'Choose from Gallery', () => pickImage(ImageSource.gallery)),
        _buildListTile(Icons.folder, 'Choose from Files', pickFile),
      ],
    );
  }

  ListTile _buildListTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.redAccent),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }

  Future<void> pickImage(ImageSource source) async {
    var status = await _requestPermission(source);
    if (status.isGranted) {
      final picked = await picker.pickImage(source: source);
      if (picked != null) {
        setState(() {
          image = picked;
        });
      }
    } else {
      _showPermissionError();
    }
  }

  Future<void> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null && result.files.single.path != null) {
      setState(() {
        image = XFile(result.files.single.path!);
      });
    }
  }

  Future<PermissionStatus> _requestPermission(ImageSource source) async {
    return source == ImageSource.camera ? await Permission.camera.request() : await Permission.storage.request();
  }

  void _showPermissionError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Permission denied. Enable it in settings."),
        action: SnackBarAction(
          label: "Settings",
          onPressed: openAppSettings,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        leading: IconButton(
          onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) { return HomeScreen(); })),
          icon: const Icon(Icons.arrow_back_outlined),
        ),
        title: const Text('Profile'),
      ),
      body: FadeInUp(
        duration: const Duration(milliseconds: 500),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.redAccent.withOpacity(0.5),
                          blurRadius: 15,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 60,
                      backgroundImage: image != null
                          ? FileImage(File(image!.path)) as ImageProvider
                          : (profilePhotoUrl != null
                          ? NetworkImage(profilePhotoUrl!)
                          : const AssetImage("assets/images/default_profile.png")
                      ) as ImageProvider,
                    ),
                  ),
                  FloatingActionButton(
                    mini: true,
                    backgroundColor: Colors.redAccent,
                    onPressed: editProfilePicture,
                    child: const Icon(Icons.edit, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                userName,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text(
                userEmail,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                color: Colors.grey[900],
                child: ListTile(
                  leading: const Icon(Icons.edit, color: Colors.white),
                  title: const Text('Edit Details', style: TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (BuildContext context) => const EditProfile()),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
