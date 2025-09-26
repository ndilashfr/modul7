import 'package:flutter/material.dart';
import 'home.dart';
import 'tujuan.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Rute awal saat aplikasi pertama kali dibuka
      initialRoute: '/',
      // Mendaftarkan semua halaman yang bisa dinavigasi
      routes: {
        '/': (context) => const HomePage(), // '/' adalah rute untuk Halaman Utama
        '/tujuan': (context) => const TujuanPage(), // '/tujuan' adalah rute untuk Halaman Tujuan
      },
    );
  }
}