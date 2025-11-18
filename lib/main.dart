import 'package:flutter/material.dart';
import 'profile.dart';
import 'editprofile.dart';
import 'uploadprofile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile App',
      routes: {
        '/': (context) => const ProfileScreen(),
        '/editprofile': (context) => const EditProfileScreen(),
        '/uploadprofile': (context) => const UploadProfilePage(),
      },
    );
  }
}
