// lib/editprofile.dart
import 'package:flutter/material.dart';

// กำหนดสีหลักที่ใช้ (ควรจะกำหนดในไฟล์ theme หรือ constants แยกต่างหาก แต่ทำซ้ำเพื่อความสะดวก)
const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม
const Color darkTextColor = Color(0xFF333333);

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      // พื้นหลังสีขาว
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // พื้นหลังสีชมพูอ่อนที่ด้านข้างและด้านล่าง (ตามลักษณะของ UI)
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Container(width: size.width * 0.1, color: primaryPinkColor),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(height: 100, color: primaryPinkColor),
          ),

          // เนื้อหาหลักของหน้า
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // AppBar (ปุ่มย้อนกลับและชื่อหน้า)
                _buildAppBar(context),
                const SizedBox(height: 50),

                // รูปโปรไฟล์พร้อมปุ่มแก้ไข (กล้อง)
                _buildProfileImage(),
                const SizedBox(height: 40),

                // ช่องกรอก Username
                _buildInputField(
                  label: 'Username',
                  hint: 'User123',
                  controller: TextEditingController(text: 'User123'),
                ),
                const SizedBox(height: 20),

                // ช่องกรอก Email
                _buildInputField(
                  label: 'Email',
                  hint: 'user1@example.com',
                  controller: TextEditingController(text: 'user1@example.com'),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 50),

                // ปุ่ม Edit
                _buildEditButton(),

                // ช่องว่างที่เหลือ
                const Spacer(),

                // แถบนำทางด้านล่าง (Bottom Navigation Bar)
                const BottomNavBar(selectedIndex: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Widget Builders ---

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: darkTextColor),
            onPressed: () {
              // Logic สำหรับปุ่มย้อนกลับ
              Navigator.pop(context);
            },
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Profile',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkTextColor,
                ),
              ),
            ),
          ),
          const SizedBox(width: 48), // เพื่อให้ชื่อหน้าอยู่ตรงกลาง
        ],
      ),
    );
  }

  Widget _buildProfileImage() {
    return Center(
      child: Stack(
        children: [
          const CircleAvatar(
            radius: 70,
            backgroundColor: darkTextColor,
            child: Icon(Icons.person_outline, size: 90, color: Colors.white),
          ),
          Positioned(
            bottom: 5,
            right: 5,
            child: GestureDetector(
              onTap: () {
                // Logic สำหรับเปลี่ยนรูปโปรไฟล์
                print('Change Profile Picture');
              },
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: darkTextColor, width: 1),
                ),
                child: const Icon(
                  Icons.camera_alt,
                  size: 20,
                  color: darkTextColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 8.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey[200], // สีเทาอ่อนสำหรับพื้นหลัง TextField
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
              controller: controller,
              keyboardType: keyboardType,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: darkTextColor,
              ),
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 15.0,
                  horizontal: 20.0,
                ),
                isDense: true,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEditButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: ElevatedButton(
        onPressed: () {
          // Logic สำหรับบันทึกการแก้ไข
          print('Edit Button Pressed - Save Changes');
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
          'Edit',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// Widget สำหรับแถบนำทางด้านล่าง (Bottom Navigation Bar) - คัดลอกและปรับปรุงจาก profile.dart
class BottomNavBar extends StatelessWidget {
  final int selectedIndex;

  const BottomNavBar({this.selectedIndex = 0, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home_outlined, 'Home', 0),
          _buildNavItem(Icons.favorite_border, 'Favorite', 1),
          _buildNavItem(Icons.location_on_outlined, 'Location', 2),
          _buildNavItem(Icons.shopping_cart_outlined, 'Cart', 3),
          _buildNavItem(Icons.person, 'Profile', 4),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final bool isSelected = index == selectedIndex;
    final Color iconColor = isSelected ? Colors.white : Colors.grey;
    final Color textColor = isSelected ? primaryGreenColor : Colors.grey;
    final Color circleColor = isSelected
        ? primaryGreenColor
        : Colors.transparent;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: circleColor,
            shape: BoxShape.circle,
            boxShadow: isSelected
                ? [
                    const BoxShadow(
                      color: Colors.black26,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Icon(icon, color: iconColor, size: 30),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: textColor,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
