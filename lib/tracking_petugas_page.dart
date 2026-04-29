import 'package:flutter/material.dart';
import 'dart:async'; // Diperlukan untuk simulasi timer

class TrackingPetugasPage extends StatefulWidget {
  final String username;

  const TrackingPetugasPage({super.key, required this.username});

  @override
  State<TrackingPetugasPage> createState() => _TrackingPetugasPageState();
}

class _TrackingPetugasPageState extends State<TrackingPetugasPage> {
  @override
  void initState() {
    super.initState();
    // Simulasi: Pop-up akan muncul otomatis setelah 3 detik halaman terbuka
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        _tampilkanNotifikasiSampai(context);
      }
    });
  }

  // FUNGSI POP-UP (SESUAI GAMBAR REFERENSI)
  void _tampilkanNotifikasiSampai(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header Biru Muda
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'Petugas Sampai Di Lokasi Anda',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ),
                const SizedBox(height: 20),
                // Gambar Petugas
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    'https://via.placeholder.com/150', // Ganti dengan aset gambar petugas Anda
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Silahkan serahkan sampah kepada petugas dan akan di timbang',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 20),
                // Status Hijau
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Petugas Sudah Di Lokasi',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 20),
                // Tombol OK
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    minimumSize: const Size(100, 40),
                  ),
                  child: const Text('OK', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Isi Build tetap sama dengan kode Anda sebelumnya
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.black),
        title: _buildUserHeader(),
        actions: [
          IconButton(icon: const Icon(Icons.phone_in_talk, color: Colors.black), onPressed: () {}),
          IconButton(icon: const Icon(Icons.chat_bubble_outline, color: Colors.black), onPressed: () {}),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text('map', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.green.shade100),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.network(
                              'https://i.stack.imgur.com/HIL43.png',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => const Center(child: Icon(Icons.map_outlined, size: 50, color: Colors.grey)),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  'https://via.placeholder.com/80',
                                  width: 80, height: 80, fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 80),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  children: [
                                    _infoTile('budi sudarso'),
                                    const SizedBox(height: 8),
                                    _infoTile('No.Hp: 08123xxxxxx'),
                                    const SizedBox(height: 8),
                                    _infoTile('jarak: 1,2 Km'),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(30)),
                            child: const Text('Petugas menuju Lokasi', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(height: 15),
                          Wrap(
                            spacing: 8, runSpacing: 8, alignment: WrapAlignment.center,
                            children: [
                              _actionButton('Chat', Colors.white, Colors.black, border: true),
                              _actionButton('Telepon', Colors.green, Colors.white),
                              _actionButton('Batalkan orderan', Colors.red.shade400, Colors.white),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // --- WIDGET HELPERS ---
  Widget _buildUserHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.person_outline, size: 16, color: Colors.green),
          const SizedBox(width: 5),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Halo ${widget.username}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black)),
              const Text('daur ulang sampahmu yuk!', style: TextStyle(fontSize: 8, color: Colors.black54)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoTile(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(border: Border.all(color: Colors.green.shade300), borderRadius: BorderRadius.circular(20)),
      child: Text(text, style: const TextStyle(fontSize: 13)),
    );
  }

  Widget _actionButton(String label, Color bgColor, Color textColor, {bool border = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20), border: border ? Border.all(color: Colors.green) : null),
      child: Text(label, style: TextStyle(color: textColor, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 70,
      decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.grey.shade300))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          const Icon(Icons.home, color: Colors.black),
          const Icon(Icons.assignment, color: Colors.grey),
          CircleAvatar(backgroundColor: Colors.green, child: const Icon(Icons.recycling, color: Colors.white, size: 25)),
          const Icon(Icons.notifications_none, color: Colors.grey),
          const Icon(Icons.person_outline, color: Colors.grey),
        ],
      ),
    );
  }
}