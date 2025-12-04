import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// --- JALUR IMPOR DIKOREKSI SESUAI STRUKTUR FOLDER ---
import 'providers/auth_provider.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
// ----------------------------------------------------

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Daftarkan AuthProvider agar tersedia di seluruh aplikasi
    return ChangeNotifierProvider<AuthProvider>(
      // Tentukan tipe secara eksplisit
      create: (context) => AuthProvider(),
      child: MaterialApp(
        title: 'App Sederhana Provider',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.blue),
        // 2. Tentukan rute aplikasi
        // Catatan: Halaman yang dipanggil di sini tidak boleh memiliki 'const'
        // kecuali konstruktornya benar-benar const (seperti HomeScreen()).
        routes: {
          '/': (context) => LoginScreen(),
          '/home': (context) => const HomeScreen(),
        },
        // 3. Gunakan Consumer untuk memutuskan halaman awal berdasarkan state login
        // Builder ini akan dipanggil setiap kali provider berubah (setelah login/logout)
        builder: (context, child) {
          // Menggunakan Provider.of untuk membaca state
          final auth = Provider.of<AuthProvider>(context);

          if (auth.isLoggedIn) {
            // Jika sudah login, tampilkan Home
            return const HomeScreen(); // Menggunakan const karena HomeScreen tidak memiliki parameter yang berubah
          } else {
            // Jika belum login, tampilkan Login Screen
            // Pastikan constructor LoginScreen tidak dipanggil dengan const
            return LoginScreen();
          }
        },
      ),
    );
  }
}
