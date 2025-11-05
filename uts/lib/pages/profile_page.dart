import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profil Saya")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔵 FOTO PROFIL BULAT DENGAN BORDER PUTIH
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.blueAccent, width: 3),
              ),
              child: const CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage(
                  'assets/profile.jpeg',
                ), // ✅ pakai foto profil
              ),
            ),

            const SizedBox(height: 20),

            // 🔤 NAMA
            const Text(
              "Valentina Veroriael",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Text("NIM: 24670039"),
            const Text("Email: veroriael@example.com"),
            const SizedBox(height: 30),

            // 🎓 INFORMASI AKADEMIK
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.school),
                SizedBox(width: 8),
                Text("Prodi: Informatika | Semester: 3"),
              ],
            ),
            const SizedBox(height: 30),

            // 🔙 TOMBOL KEMBALI
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text("Kembali ke Dashboard"),
            ),
          ],
        ),
      ),
    );
  }
}
