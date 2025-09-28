// lib/login.dart
import 'package:flutter/material.dart';
import 'userhomepage.dart'; // Import สำหรับปุ่ม Login
import 'register.dart'; // **สำคัญ: Import สำหรับปุ่ม Register**

// กำหนดสีหลักที่ใช้ในหน้า Login
const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม Login
const Color darkTextColor = Color(0xFF333333);

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ใช้ MediaQuery เพื่อกำหนดความสูงของพื้นที่สีชมพูอ่อนให้คลุมทั้งหน้าจอ
    final size = MediaQuery.of(context).size;

    return Scaffold(
      // กำหนดสีพื้นหลังหลักเป็นสีชมพูอ่อน
      backgroundColor: primaryPinkColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ส่วนหัว (ปุ่มย้อนกลับ)
              Padding(
                padding: const EdgeInsets.only(top: 16.0, left: 16.0),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: darkTextColor,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),

              // ช่องว่างเพื่อจัดตำแหน่งส่วนประกอบให้อยู่ตรงกลางค่อนไปทางบน
              SizedBox(height: size.height * 0.1),

              // Logo (รูปภาพมีเส้นมีดและส้อม)
              const Center(
                child: Icon(
                  Icons.restaurant_menu, // ใช้ Icon แทนรูปภาพจริง
                  size: 80,
                  color: darkTextColor,
                ),
              ),
              const Center(
                child: Text(
                  '- GOOD FOOD -',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: darkTextColor,
                  ),
                ),
              ),

              // ช่องว่าง
              SizedBox(height: size.height * 0.08),

              // กล่องสำหรับ Email
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30.0,
                  vertical: 8.0,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color:
                        Colors.grey[200], // สีเทาอ่อนสำหรับพื้นหลัง TextField
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: 'Your Email',
                      prefixIcon: Icon(
                        Icons.person_outline,
                        color: Colors.grey,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 15.0,
                        horizontal: 20.0,
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                ),
              ),

              // กล่องสำหรับ Password
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30.0,
                  vertical: 8.0,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color:
                        Colors.grey[200], // สีเทาอ่อนสำหรับพื้นหลัง TextField
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: 'Your Password',
                      prefixIcon: Icon(Icons.lock_outline, color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 15.0,
                        horizontal: 20.0,
                      ),
                    ),
                    obscureText: true,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // ปุ่ม Login
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 80.0),
                child: ElevatedButton(
                  onPressed: () {
                    // นำทางไปยัง UserHomePage
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const UserHomePage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreenColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    elevation: 5,
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ข้อความ "Don't have an account? Register"
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: darkTextColor),
                  ),
                  GestureDetector(
                    onTap: () {
                      // **โค้ดที่ถูกแก้ไข: นำทางไปยัง RegisterPage**
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterPage(),
                        ),
                      );
                    },
                    child: Text(
                      'Register',
                      style: TextStyle(
                        color: Colors.blue[600],
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
