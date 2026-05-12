import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home_screen.dart'; // import dari /lib langsung

void main() {
  WidgetsFlutterBinding.ensureInitialized(); // pastikan Flutter siap sebelum apapun
  // Kunci orientasi ke portrait agar kamera YOLO tidak berputar
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const EcoScanApp()); // jalankan aplikasi
}

class EcoScanApp extends StatelessWidget {
  const EcoScanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoScan',
      debugShowCheckedModeBanner: false, // hilangkan banner "DEBUG" di pojok
      theme: ThemeData(
        brightness: Brightness.dark,            // tema gelap
        colorSchemeSeed: const Color(0xFF4CAF50), // seed warna hijau
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const HomeScreen(), // tampilan pertama yang dibuka
    );
  }
}
