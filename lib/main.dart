<<<<<<< HEAD
// Di file: main.dart

import 'package:flutter/material.dart';
import 'register_screen.dart';

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFFFFFFFFF), 
      ),
      debugShowCheckedModeBanner: false,
      home: RegisterScreen(),
    ),
  );
}

=======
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
>>>>>>> b0b45efa174f64d7db133cf3d904b0e9850eb650
