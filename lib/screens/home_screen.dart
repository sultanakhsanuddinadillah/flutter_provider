import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _handleLogout(BuildContext context) {
    // Panggil method logout di Provider untuk membersihkan state
    Provider.of<AuthProvider>(context, listen: false).logout();

    // Navigasi kembali ke Login Screen
    Navigator.of(context).pushReplacementNamed('/');
  }

  @override
  Widget build(BuildContext context) {
    // Menggunakan Consumer untuk mendengarkan perubahan AuthProvider
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        final username =
            authProvider.username ?? 'Tamu'; // Pasti ada, tapi jaga-jaga
        return Scaffold(
          appBar: AppBar(
            title: const Text('Halaman Utama'),
            backgroundColor: Colors.teal,
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Icon(Icons.person_pin, size: 100, color: Colors.teal),
                const SizedBox(height: 20),
                Text(
                  'Selamat Datang, ${username}!',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                // Tombol Logout yang membersihkan state
                ElevatedButton.icon(
                  onPressed: () => _handleLogout(context),
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
