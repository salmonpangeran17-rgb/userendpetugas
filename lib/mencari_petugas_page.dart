import 'package:flutter/material.dart';
import 'dart:async';
import 'tracking_petugas_page.dart';

class MencariPetugasPage extends StatefulWidget {
  // 1. Tambahkan parameter username di constructor agar bisa menerima data dari halaman sebelumnya
  final String username; 

  const MencariPetugasPage({super.key, required this.username});

  @override
  State<MencariPetugasPage> createState() => _MencariPetugasPageState();
}

class _MencariPetugasPageState extends State<MencariPetugasPage> {
  @override
  void initState() {
    super.initState();
    // Simulasi pencarian selama 4 detik
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        // 2. Kirim variabel username ke TrackingPetugasPage
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => TrackingPetugasPage(username: widget.username),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFF0F9F1,
      ), // Warna latar belakang hijau pucat
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 100),
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              color: const Color(
                0xFFB4BCB4,
              ), // Warna abu-abu transparan sesuai gambar
              child: const Column(
                children: [
                  Text(
                    'Mencari Petugas Terdekat .....',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Mohon tunggu',
                    style: TextStyle(fontSize: 16, color: Colors.black),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Loading Animation Placeholder
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: const Color(0xFF333333),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey, width: 2),
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                    SizedBox(height: 15),
                    Text(
                      'Loading..',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Information Text
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Kami sedang mencari petugas yang tersedia di sekitar anda .',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  height: 1.5,
                ),
              ),
            ),

            const Spacer(),

            // Cancel Button
            Padding(
              padding: const EdgeInsets.only(bottom: 50),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Kembali ke halaman sebelumnya
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  side: const BorderSide(
                    color: Color(0xFF4CAF50),
                  ), // Border hijau
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 12,
                  ),
                ),
                child: const Text('Batalkan', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}