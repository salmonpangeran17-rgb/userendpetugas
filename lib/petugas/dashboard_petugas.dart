import 'package:flutter/material.dart';
import './models/order.dart';
import 'detail_order.dart';
import 'riwayat_page.dart';
import 'akun_page.dart';

const primaryColor = Color(0xFF4CAF50);

class DashboardPetugas extends StatefulWidget {
  const DashboardPetugas({super.key});

  @override
  State<DashboardPetugas> createState() => _DashboardPetugasState();
}

class _DashboardPetugasState extends State<DashboardPetugas> {
  int _selectedIndex = 0;
  bool isOnline = true;

  final List<Order> orders = [
    Order(nama: "Bodida", alamat: "RT 10, Desa Sigungguan", code: "0025"),
    Order(nama: "Slamet", alamat: "Desa Kedungrejo", code: "0027"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F1F1),

      body: IndexedStack(
        index: _selectedIndex,
        children: [
          buildDashboard(),
          const RiwayatPage(),
          const AkunPage(),
        ],
      ),

      bottomNavigationBar: Container(
        height: 70,
        decoration: const BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          onTap: (index) => setState(() => _selectedIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
          ],
        ),
      ),
    );
  }

  /// ================= DASHBOARD =================
  Widget buildDashboard() {
    return SafeArea(
      child: Column(
        children: [

          /// HEADER
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            child: Row(
              children: [

                GestureDetector(
                  onTap: () => setState(() => _selectedIndex = 2),
                  child: const CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: primaryColor),
                  ),
                ),

                const SizedBox(width: 10),

                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Sarah",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Petugas BankTrash",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),

                const Spacer(),

                Row(
                  children: [
                    Text(
                      isOnline ? "Online" : "Offline",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Switch(
                      value: isOnline,
                      activeColor: primaryColor,
                      activeTrackColor: Colors.white54,
                      onChanged: (v) => setState(() => isOnline = v),
                    ),
                  ],
                ),
              ],
            ),
          ),

          /// CONTENT
          Expanded(
            child: ListView(
              children: [

                /// MAP
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    height: 180,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        "assets/image.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                /// ORDERS
                ...orders.map((order) {
                  return OrderCard(
                    order: order,
                    isOnline: isOnline,
                    onTolak: () {
                      setState(() => orders.remove(order));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Order ditolak")),
                      );
                    },
                    onTerima: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailOrderPage(order: order),
                        ),
                      );
                    },
                  );
                }),

                /// AKTIVITAS
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          color: Colors.black.withOpacity(0.05),
                        )
                      ],
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Aktivitas Hari Ini",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [Text("Jumlah Orderan"), Text("2")],
                        ),
                        SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [Text("Jumlah Sampah"), Text("20 Kg")],
                        ),
                        SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [Text("Transaksi Selesai"), Text("1")],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ================= ORDER CARD =================
class OrderCard extends StatelessWidget {
  final Order order;
  final bool isOnline;
  final VoidCallback onTolak;
  final VoidCallback onTerima;

  const OrderCard({
    super.key,
    required this.order,
    required this.isOnline,
    required this.onTolak,
    required this.onTerima,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [

          Row(
            children: [
              CircleAvatar(
                backgroundColor: primaryColor,
                child: Text(
                  order.nama[0],
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(order.nama,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(order.alamat),
                    Text("Kode: ${order.code}",
                        style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              )
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onTolak,
                  child: const Text("Tolak"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: isOnline ? onTerima : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isOnline ? primaryColor : Colors.grey,
                  ),
                  child: const Text("Terima"),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}