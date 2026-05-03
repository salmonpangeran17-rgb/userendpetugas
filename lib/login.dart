import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'register.dart';
import 'dashboard.dart';
import 'petugas/dashboard_petugas.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final TextEditingController usernameEmailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDEDED),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // ===== HEADER =====
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
              child: Image.asset(
                'assets/gambar 1.jpeg',
                width: double.infinity,
                height: 280,
                fit: BoxFit.cover,
                alignment: Alignment(0.6, 0),
              ),
            ),

            // ===== CARD =====
            Transform.translate(
              offset: const Offset(0, -30),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 12,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      // ===== TOGGLE =====
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const RegisterPage(),
                                    ),
                                  );
                                },
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  child: Text(
                                    'Daftar',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: Colors.black54),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: const Text(
                                  'Login',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ===== INPUT =====
                      _buildField(
                        'Username/Email',
                        usernameEmailController,
                        icon: Icons.person_outline,
                      ),

                      _buildField(
                        'Password',
                        passwordController,
                        icon: Icons.lock_outline,
                        isPassword: true,
                      ),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            _showSnackbar(
                              context,
                              'Fitur lupa password akan segera hadir',
                            );
                          },
                          child: const Text(
                            'Lupa password?',
                            style: TextStyle(color: Colors.green),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // ===== BUTTON =====
                      ElevatedButton(
                        onPressed: () {
                          _handleLogin(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text('Masuk'),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),
            const Text('Powered by :'),
          ],
        ),
      ),
    );
  }

  // ===== FIELD =====
  Widget _buildField(
    String label,
    TextEditingController controller, {
    IconData? icon,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Colors.green.withOpacity(0.1),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Colors.green),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Colors.green, width: 2),
          ),
        ),
      ),
    );
  }

  // ===== LOGIN API =====
  Future<void> _handleLogin(BuildContext context) async {
    String usernameEmail = usernameEmailController.text.trim();
    String password = passwordController.text;

    if (usernameEmail.isEmpty || password.isEmpty) {
      _showSnackbar(context, 'Isi semua data');
      return;
    }

    final response = await http.post(
      Uri.parse('http://10.0.2.2:3000/login'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
  "email": usernameEmail,
  "password": password,
}),
    );

final data = jsonDecode(response.body);

if (data['status'] == 'success') {

  // 🔥 SIMPAN LOGIN
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isLogin', true);
  await prefs.setString('nama', data['nama']);
  await prefs.setString('role', data['role']);

  if (data['role'] == 'admin' || data['role'] == 'petugas') {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardPetugas(
          nama: data['nama'],
        ),
      ),
    );
  } else {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardPage(
          username: data['nama'], // 🔥 FIX DI SINI
          nomor: data['id'].toString().padLeft(3, '0'),
        ),
      ),
    );
  }

} else {
  _showSnackbar(context, "Login gagal");
}
  }
  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}