import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/detail_kegiatan_page.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  // Memastikan binding Flutter telah diinisialisasi sebelum menjalankan kode async.
  WidgetsFlutterBinding.ensureInitialized();
  // Menginisialisasi data lokalisasi untuk format tanggal 'id_ID' (Indonesia).
  await initializeDateFormatting('id_ID', null);

  runApp(const EduPlannerApp());
}

/// Widget root untuk aplikasi EduPlanner.
///
/// Bertanggung jawab untuk mengkonfigurasi tema global dan navigasi (routes).
class EduPlannerApp extends StatelessWidget {
  const EduPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 'Seed' color adalah basis untuk palet ColorScheme yang dihasilkan secara otomatis.
    final Color themeSeedColor = const Color(0xFFE91E63).withOpacity(0.8);
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: themeSeedColor,
      brightness: Brightness.light,
      primary: themeSeedColor,
      background: const Color(0xFFFFF8FA), // Background pink sangat muda
    );

    return MaterialApp(
      title: 'EduPlanner',
      theme: ThemeData(
        colorScheme: colorScheme,
        primaryColor: themeSeedColor,
        scaffoldBackgroundColor: const Color(0xFFFFF8FA),

        // Menggunakan font 'Inter'. Pastikan font ini ditambahkan di pubspec.yaml.
        fontFamily: 'Inter',

        // Konfigurasi tema untuk AppBar global.
        appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: const Color(0xFFFFF8FA), // Menyatu dengan scaffold
          foregroundColor: colorScheme.onBackground, // Warna ikon dan teks
          titleTextStyle: const TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        // Konfigurasi tema untuk InputDecoration (TextField, dsb.).
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none, // Desain flat tanpa border
          ),
          prefixIconColor: colorScheme.primary,
        ),

        // Konfigurasi tema untuk ElevatedButton.
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: colorScheme.primary,
            foregroundColor: colorScheme.onPrimary,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 1,
          ),
        ),

        // Konfigurasi tema untuk TextButton.
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: colorScheme.primary),
        ),

        // Konfigurasi tema untuk Card.
        cardTheme: CardThemeData(
          elevation: 0.5, // Memberi sedikit pemisah dari background
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            // Border halus untuk definisi yang lebih jelas
            side: BorderSide(color: themeSeedColor.withOpacity(0.15), width: 1),
          ),
          color: Colors.white,
          surfaceTintColor: Colors.white, // Mencegah tint warna otomatis
        ),

        // Konfigurasi tema untuk FloatingActionButton.
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,

      // 'initialRoute' digunakan bersama 'routes' untuk menentukan halaman awal.
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/detail': (context) => const DetailKegiatanPage(),
      },
    );
  }
}
