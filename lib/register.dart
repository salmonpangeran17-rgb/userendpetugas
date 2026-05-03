import 'package:flutter/material.dart';
import 'login.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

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

  void _handleRegister(BuildContext context) async {
  String username = usernameController.text.trim();
  String email = emailController.text.trim();
  String phone = phoneController.text.trim();
  String password = passwordController.text;
  String confirmPassword = confirmPasswordController.text;

  // 🔥 VALIDASI SEMUA FIELD
  if (username.isEmpty || email.isEmpty || phone.isEmpty || password.isEmpty) {
    _showSnackbar(context, 'Isi semua data');
    return;
  }

  // 🔥 VALIDASI EMAIL
  if (!email.contains('@')) {
    _showSnackbar(context, 'Email tidak valid');
    return;
  }

  // 🔥 VALIDASI PASSWORD
  if (password != confirmPassword) {
    _showSnackbar(context, 'Password tidak sama');
    return;
  }
   final response = await http.post(
  Uri.parse('http://10.0.2.2:3000/register'),
  headers: {"Content-Type": "application/json"},
  body: jsonEncode({
    "nama": username,
    "email": emailController.text,
    "password": password,
    "role": selectedRole,
    "nomor_hp": phoneController.text,
  }),
);

final data = jsonDecode(response.body);

if (data['status'] == 'success') {
  _showSnackbar(context, 'Registrasi berhasil');

  Future.delayed(const Duration(seconds: 1), () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginPage()),
    );
  });

} else {
  _showSnackbar(context, 'Register gagal');
}

}

void _showSnackbar(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(message)));
}
}