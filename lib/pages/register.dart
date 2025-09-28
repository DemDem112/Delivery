// lib/register.dart
import 'package:flutter/material.dart';
import 'login.dart'; // **สำคัญ: Import หน้า LoginPage**

// กำหนดสีหลักที่ใช้
const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม Register
const Color darkTextColor = Color(0xFF333333);
const Color inputFieldColor = Color(
  0xFFEBEBEB,
); // สีเทาอ่อนสำหรับพื้นหลังช่องกรอก

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String? _selectedRole;
  final List<String> userRoles = ['Customer', 'Rider'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // กำหนดสีพื้นหลังหลักเป็นสีชมพูอ่อน
      backgroundColor: primaryPinkColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ส่วนหัว (ปุ่มย้อนกลับ)
              _buildAppBar(context),

              // Logo (รูปภาพมีเส้นมีดและส้อม)
              const SizedBox(height: 20),
              _buildLogoSection(),
              const SizedBox(height: 40),

              // ฟอร์มกรอกข้อมูล
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: Column(
                  children: [
                    // Email
                    _buildInputField(
                      hint: 'Your Email',
                      icon: Icons.person_outline,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 20),

                    // Username
                    _buildInputField(
                      hint: 'Your Username',
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 20),

                    // Password
                    _buildInputField(
                      hint: 'Password',
                      icon: Icons.lock_outline,
                      isPassword: true,
                    ),
                    const SizedBox(height: 20),

                    // Repeat Password
                    _buildInputField(
                      hint: 'Repeat Password',
                      icon: Icons.lock_outline,
                      isPassword: true,
                    ),
                    const SizedBox(height: 20),

                    // Customer / Rider (Dropdown)
                    _buildRoleDropdown(),
                    const SizedBox(height: 20),

                    // Your Phone
                    _buildInputField(
                      hint: 'Your Phone',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 50),

                    // ปุ่ม Register
                    _buildRegisterButton(),
                    const SizedBox(height: 20),

                    // ข้อความ "Already have an account? Login"
                    _buildLoginLink(context),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // --- Widget Builders ---

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, left: 16.0),
      child: Align(
        alignment: Alignment.topLeft,
        child: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: darkTextColor),
          onPressed: () {
            // Logic สำหรับปุ่มย้อนกลับ
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  Widget _buildLogoSection() {
    return Column(
      children: const [
        Icon(
          Icons.restaurant_menu, // ใช้ Icon แทนรูปภาพจริง
          size: 80,
          color: darkTextColor,
        ),
        Text(
          '- GOOD FOOD -',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: darkTextColor,
          ),
        ),
      ],
    );
  }

  Widget _buildInputField({
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: inputFieldColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 15.0,
            horizontal: 20.0,
          ),
        ),
        keyboardType: keyboardType,
        obscureText: isPassword,
      ),
    );
  }

  Widget _buildRoleDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: inputFieldColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.person_outline, color: Colors.grey),
          hintText: 'Customer / Rider',
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 15.0,
            horizontal: 20.0,
          ),
        ),
        icon: const Icon(Icons.arrow_drop_down, color: darkTextColor),
        value: _selectedRole,
        items: userRoles.map((String role) {
          return DropdownMenuItem<String>(
            value: role,
            child: Row(
              children: [
                if (role == 'Rider')
                  const Icon(Icons.two_wheeler, size: 18, color: darkTextColor),
                const SizedBox(width: 8),
                Text(role),
              ],
            ),
          );
        }).toList(),
        onChanged: (newValue) {
          setState(() {
            _selectedRole = newValue;
          });
        },
      ),
    );
  }

  Widget _buildRegisterButton() {
    return ElevatedButton(
      onPressed: () {
        // Logic สำหรับการลงทะเบียน
        print('Register Button Pressed');
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGreenColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(vertical: 15),
        elevation: 5,
      ),
      child: const Text(
        'Register',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildLoginLink(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Already have an anaccount? ",
          style: TextStyle(color: darkTextColor),
        ),
        GestureDetector(
          onTap: () {
            // **โค้ดที่ถูกแก้ไข: นำทางไปยัง LoginPage**
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
            );
          },
          child: Text(
            'Login',
            style: TextStyle(
              color: Colors.blue[600],
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
