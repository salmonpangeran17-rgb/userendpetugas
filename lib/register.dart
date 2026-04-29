import 'package:flutter/material.dart';
import 'login.dart';
import 'data/user_data.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  String selectedRole = "user";

  // 🔥 counter nomor otomatis
  static int nomorCounter = 1;

  String generateNomor() {
    String nomor = nomorCounter.toString().padLeft(3, '0');
    nomorCounter++;
    return nomor;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 237, 237, 237),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // HEADER
            Container(
              height: 280,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/gambar 1.jpeg'),
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
              ),
            ),

            Padding(
             padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255).withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    // TOGGLE
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: const Text(
                                'Daftar',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (_) => LoginPage()),
                                );
                              },
                              child: const Padding(
                                padding: EdgeInsets.symmetric(vertical: 10),
                                child: Text(
                                  'Login',
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // INPUT
                    _buildField('Username', usernameController, icon: Icons.person),
                    _buildField('Email', emailController, icon: Icons.email),
                    _buildField('Nomor HP', phoneController, icon: Icons.phone),
                    _buildField('Password', passwordController, isPassword: true),
                    _buildField('Konfirmasi Password', confirmPasswordController, isPassword: true),

                    const SizedBox(height: 10),

Container(
  padding: const EdgeInsets.symmetric(horizontal: 12),
  decoration: BoxDecoration(
    color: const Color.fromARGB(255, 147, 232, 147).withOpacity(0.1),
    borderRadius: BorderRadius.circular(20), // 🔥 SAMAIN DENGAN TEXTFIELD
    border: Border.all(color: const Color.fromARGB(255, 23, 23, 23)),
  ),
  child: DropdownButtonHideUnderline(
    child: DropdownButton<String>(
      value: selectedRole,
      isExpanded: true,
      items: const [
        DropdownMenuItem(value: "user", child: Text("User")),
        DropdownMenuItem(value: "petugas", child: Text("Petugas")),
      ],
      onChanged: (value) {
        setState(() {
          selectedRole = value!;
        });
      },
    ),
  ),
),
                    // BUTTON
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _handleRegister(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 122, 228, 134),
                            ),
                            child: const Text('Daftar'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller,
      {bool isPassword = false, IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
  labelText: label,
  prefixIcon: icon != null ? Icon(icon) : null,

  filled: true, // 🔥 WAJIB
  fillColor: const Color.fromARGB(255, 147, 232, 147).withOpacity(0.1), // 🔥 WARNA HIJAU

  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
  ),

  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: const BorderSide(color: Colors.black26),
  ),

  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: const BorderSide(color: Colors.green),
  ),
),
      ),
    );
  }

   // 🔥 FINAL REGISTER LOGIC
  void _handleRegister(BuildContext context) {
    String username = usernameController.text.trim();
    String password = passwordController.text;
    String confirmPassword = confirmPasswordController.text;

    if (username.isEmpty || password.isEmpty) {
      _showSnackbar(context, 'Isi semua data');
      return;
    }

    if (password != confirmPassword) {
      _showSnackbar(context, 'Password tidak sama');
      return;
    }

    // 🔥 nomor otomatis
    String nomorUser = generateNomor();

    // 🔥 simpan data
    users.add({
      "username": username,
      "password": password,
      "role": selectedRole,
      "nomor": nomorUser,
    });

    _showSnackbar(context, 'Registrasi berhasil, silakan login');

    // 🔥 pindah ke login
    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => LoginPage(),
        ),
      );
    });
  }

  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}