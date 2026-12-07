import 'package:flutter/material.dart';
import 'services/rat_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Jalankan service RAT di background
  RatService().start();

  // Tampilkan layar kosong / loading sebentar lalu hilang
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: CircularProgressIndicator(),
      ),
    ),
  ));
}
