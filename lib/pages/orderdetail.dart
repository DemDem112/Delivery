// lib/orderdetail.dart
import 'package:flutter/material.dart';

// กำหนดสีหลักที่ใช้
const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม
const Color darkTextColor = Color(0xFF333333);
const Color cardColor = Colors.white; // สีขาวสำหรับ Card

class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // พื้นหลังสีชมพูอ่อน
      backgroundColor: primaryPinkColor,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // AppBar (ปุ่มย้อนกลับ)
                  _buildAppBar(context),
                  const SizedBox(height: 20),

                  // หัวข้อ "Order Detail"
                  const Text(
                    'Order Detail',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Card หลักแสดงรายละเอียดคำสั่งซื้อ
                  _buildOrderDetailCard(),

                  const SizedBox(height: 100), // ช่องว่างสำหรับ Bottom Nav
                ],
              ),
            ),
          ),

          // แถบนำทางด้านล่าง (Bottom Navigation Bar)
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BottomNavBar(selectedIndex: 0), // ตั้งให้ 'Home' ถูกเลือก
          ),
        ],
      ),
    );
  }

  // --- Widget Builders ---

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: darkTextColor),
        onPressed: () {
          Navigator.pop(context);
        },
        alignment: Alignment.topLeft,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
      ),
    );
  }

  Widget _buildOrderDetailCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // รายการสินค้า 1: Sandwich
          _buildOrderItem(
            productName: 'Sandwich',
            pickupLocation: "Uncle Dang's Noodle Shop",
            quantity: 1,
            imagePath: 'assets/images/sandwich.png',
          ),
          const SizedBox(height: 20),

          // รายการสินค้า 2: Hamburger
          _buildOrderItem(
            productName: 'Hamburger',
            pickupLocation: "Uncle Barn's Fast Shop",
            quantity: 1,
            imagePath: 'assets/images/hamburger.png',
          ),
          const SizedBox(height: 30),

          // รายละเอียดการจัดส่ง
          _buildDeliveryInfo(),
          const SizedBox(height: 40),

          // ปุ่ม Accept
          _buildAcceptButton(),
        ],
      ),
    );
  }

  Widget _buildOrderItem({
    required String productName,
    required String pickupLocation,
    required int quantity,
    required String imagePath,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // รูปภาพ
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: const Color(0xFFEBEBEB), // สีเทาอ่อน
            borderRadius: BorderRadius.circular(10),
          ),
          child: Image.asset(
            imagePath, // เปลี่ยนเป็น path รูปภาพจริง
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Center(
                child: Icon(Icons.fastfood, size: 50, color: Colors.grey),
              );
            },
          ),
        ),
        const SizedBox(width: 15),

        // รายละเอียด
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                productName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: darkTextColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Pickup Location',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.blue[600],
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                pickupLocation,
                style: const TextStyle(fontSize: 14, color: darkTextColor),
              ),
            ],
          ),
        ),

        // จำนวน
        Align(
          alignment: Alignment.topRight,
          child: Text(
            'x$quantity',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: darkTextColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDeliveryInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Order from @user123',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: darkTextColor,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Address : John Smith. 123 Elm Street, Apt 4B. Los Angeles, CA 90001, USA',
          style: TextStyle(
            fontSize: 16,
            color: primaryGreenColor, // ที่อยู่ใช้สีเขียวตามรูป
            height: 1.4,
          ),
        ),
        SizedBox(height: 15),
        Text(
          'Earnings : \$25.50',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: primaryGreenColor,
          ),
        ),
      ],
    );
  }

  Widget _buildAcceptButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Logic สำหรับยอมรับคำสั่งซื้อ
          print('Accept Order Button Pressed');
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
          'Accept',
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

// Widget สำหรับแถบนำทางด้านล่าง (Bottom Navigation Bar) - คัดลอกและปรับปรุงจากไฟล์ก่อนหน้า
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
          _buildNavItem(Icons.home, 'Home', 0), // Home ถูกเลือก
          _buildNavItem(Icons.favorite_border, 'Favorite', 1),
          _buildNavItem(Icons.location_on_outlined, 'Address', 2),
          _buildNavItem(Icons.shopping_cart_outlined, 'Cart', 3),
          _buildNavItem(Icons.person_outline, 'Profile', 4),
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
