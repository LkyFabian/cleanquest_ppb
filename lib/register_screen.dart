import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Warna-warna kustom dari gambar
    final Color kBrandGreen = Color(0xFF6B7A57);
    final Color kMutedGreen = Color(0xFFa0bda0); // Perkiraan untuk subtitle
    final Color kFieldBorder = Color(0xFFD3D3D3);
    final Color kFieldBackground = Colors.white;

    return Scaffold(
      // Kita gunakan Center agar semua konten ada di tengah
      body: Center(
        // 1. INI PENTING: Agar bisa di-scroll saat keyboard muncul
        child: SingleChildScrollView(
          
          // Padding agar konten tidak menempel di tepi layar
          child: Padding(
            // Beri padding atas & bawah agar tidak terlalu nempel
            padding: EdgeInsets.symmetric(horizontal: 32.0, vertical: 40.0),
            
            // ConstrainedBox untuk membatasi lebar di layar besar (seperti web)
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 400),
              
              // Column untuk menyusun widget secara vertikal
              child: Column(
                
                // 2. INI JAWABANNYA: Mengelompokkan semua di TENGAH
                mainAxisAlignment: MainAxisAlignment.center,
                
                // crossAxisAlignment.stretch membuat widget seperti tombol jadi lebar penuh
                crossAxisAlignment: CrossAxisAlignment.stretch,
                
                children: [
                  
                  // 1. Logo
                  Image.asset(
                    'assets/images/logo.png', // Path ke gambarmu
                    width: 120, // Ukuran logo
                  ),
                  
                  SizedBox(height: 1),
                  Text(
                    'CQ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: kBrandGreen,
                    ),
                  ),
                  SizedBox(height: 24),

                  // 2. Teks Selamat Datang (INI TADI HILANG)
                  Text(
                    'Selamat Datang!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Mari bersama kita menjaga lingkungan',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: kMutedGreen,
                    ),
                  ),
                  SizedBox(height: 40),

                  // 3. Form Input (Text Fields)
                  _buildTextField(
                    label: 'Masukkan Nama',
                    borderColor: kFieldBorder,
                    fillColor: kFieldBackground,
                    focusColor: kBrandGreen,
                  ),
                  SizedBox(height: 16),
                  _buildTextField(
                    label: 'Masukkan Email',
                    borderColor: kFieldBorder,
                    fillColor: kFieldBackground,
                    focusColor: kBrandGreen,
                  ),
                  SizedBox(height: 16),
                  _buildTextField(
                    label: 'Masukkan Password',
                    isObscure: true,
                    borderColor: kFieldBorder,
                    fillColor: kFieldBackground,
                    focusColor: kBrandGreen,
                  ),
                  SizedBox(height: 16),
                  _buildTextField(
                    label: 'Konfirmasi Password',
                    isObscure: true,
                    borderColor: kFieldBorder,
                    fillColor: kFieldBackground,
                    focusColor: kBrandGreen,
                  ),
                  SizedBox(height: 32),

                  // 4. Tombol Daftar
                  ElevatedButton(
                    onPressed: () {
                      print('Tombol Daftar diklik!');
                    },
                    child: Text(
                      'Daftar',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kBrandGreen,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                  SizedBox(height: 24),

                  // 5. Link "Masuk"
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Sudah memiliki akun? ',
                        style: TextStyle(color: Colors.grey[400]),
                      ),
                      GestureDetector(
                        onTap: () {
                          print('Link Masuk diklik!');
                        },
                        child: Text(
                          'Masuk',
                          style: TextStyle(
                            color: kBrandGreen,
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
    );
  }

  // Widget helper pribadi untuk membuat TextField
  Widget _buildTextField({
    required String label,
    bool isObscure = false,
    required Color borderColor,
    required Color fillColor,
    required Color focusColor,
  }) {
    return TextField(
      obscureText: isObscure,
      style: TextStyle(color: Colors.black),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey[600]),
        filled: true,
        fillColor: fillColor,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: focusColor, width: 2.0),
        ),
      ),
    );
  }
}