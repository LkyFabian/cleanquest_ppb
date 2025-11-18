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

