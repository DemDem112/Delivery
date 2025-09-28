// lib/address.dart
import 'package:flutter/material.dart';

// กำหนดสีหลักที่ใช้ (ควรจะกำหนดในไฟล์ theme หรือ constants แยกต่างหาก)
const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม
const Color darkTextColor = Color(0xFF333333);

class AddressPage extends StatelessWidget {
  const AddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      // พื้นหลังสีชมพูอ่อน
      backgroundColor: primaryPinkColor,
      body: Stack(
        children: [
          // เนื้อหาหลักของหน้า
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // AppBar (ปุ่มย้อนกลับและชื่อหน้า)
                  _buildAppBar(context, 'Delivery address'),
                  const SizedBox(height: 30),

                  // หัวข้อ "My Address"
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'My Address',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: darkTextColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // ข้อมูลที่อยู่ปัจจุบัน (Address Card/Widget)
                  _buildAddressCard(),
                  const SizedBox(height: 30),

                  // ปุ่ม "Add new Address"
                  _buildAddAddressButton(),

                  // ช่องว่างที่เหลือ (ดันเนื้อหาขึ้นไปด้านบนและพื้นที่ให้ Bottom Nav)
                  SizedBox(height: size.height * 0.4),
                ],
              ),
            ),
          ),

          // แถบนำทางด้านล่าง (Bottom Navigation Bar)
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BottomNavBar(selectedIndex: 2), // ตั้งให้ 'Address' ถูกเลือก
          ),
        ],
      ),
    );
  }

  // --- Widget Builders ---

  Widget _buildAppBar(BuildContext context, String title) {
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
          Expanded(
            child: Center(
              child: Text(
                title,
                style: const TextStyle(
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

  Widget _buildAddressCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        padding: const EdgeInsets.all(15.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon บ้าน
            const Padding(
              padding: EdgeInsets.only(top: 4.0, right: 10.0),
              child: Icon(Icons.home, color: primaryGreenColor, size: 30),
            ),

            // รายละเอียดที่อยู่
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Home',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '742 Evergreen Terrace Springfield,\nIL 62704 United States',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'User123',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),

            // ปุ่มแก้ไข
            IconButton(
              icon: const Icon(
                Icons.edit_outlined,
                color: Colors.grey,
                size: 24,
              ),
              onPressed: () {
                print('Edit Address Tapped');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddAddressButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: ElevatedButton(
        onPressed: () {
          print('Add New Address Button Pressed');
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreenColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(vertical: 15),
          elevation: 5,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.add_circle_outline, color: Colors.white, size: 24),
            SizedBox(width: 8),
            Text(
              'Add new Address',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
          _buildNavItem(Icons.location_on_outlined, 'Address', 2),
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
