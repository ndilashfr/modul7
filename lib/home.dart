import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D47A1), // Warna biru tua
      appBar: AppBar(
        title: const Text(
          "Ini Halaman Home",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0, // Menghilangkan bayangan app bar
      ),
      body: SingleChildScrollView(
        // Agar bisa di-scroll jika konten melebihi layar
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Banyak aplikasi memiliki beberapa layar untuk menampilkan informasi yang berbeda. Contohnya, ada layar produk, dan ketika pengguna mengklik produk, akan muncul layar dengan detail produk tersebut.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                const SizedBox(height: 30),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 2,
                        blurRadius: 5,
                      )
                    ],
                  ),
                  // --- PERUBAHAN DI SINI ---
                  // Mengganti Icon dengan Image.asset
                  // Pastikan path 'assets/images/home.png' sesuai dengan lokasi file Anda
                  child: Image.asset(
                    'assets/images/home.png', // Ganti dengan path gambar Anda yang baru
                    width: 80,
                    height: 80,
                    errorBuilder: (context, error, stackTrace) {
                      // Tampilan jika gambar gagal dimuat
                      return const Icon(
                        Icons.home,
                        size: 80,
                        color: Color(0xFF0D47A1),
                      );
                    },
                  ),
                  // --------------------------
                ),
                const SizedBox(height: 30),
                const Text(
                  'Pertama, kita perlu membuat dua halaman atau "routes" yang ingin kita tampilkan. Selanjutnya, kita gunakan perintah Navigator.push() untuk berpindah dari halaman pertama ke halaman kedua. Ini seperti kita membuka halaman baru. Terakhir, kita bisa kembali dari halaman kedua ke halaman pertama menggunakan Navigator.pop(). Seperti menutup halaman kedua dan kembali ke halaman pertama.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red, // Warna tombol
                    foregroundColor: Colors.white, // Warna teks
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 15),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    // Perintah untuk pindah ke halaman dengan rute bernama '/tujuan'
                    Navigator.pushNamed(context, '/tujuan');
                  },
                  child: const Text("Ke halaman tujuan >"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

