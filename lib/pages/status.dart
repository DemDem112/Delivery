// lib/status.dart
import 'package:flutter/material.dart';

// กำหนดสีหลักที่ใช้
const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม
const Color darkTextColor = Color(0xFF333333);
const Color redButtonColor = Color(0xFFD32F2F); // สีแดงสำหรับปุ่มยกเลิก

class StatusPage extends StatelessWidget {
  const StatusPage({super.key});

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

                  // หัวข้อ "Status"
                  const Text(
                    'Status',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Card หลักแสดงรายละเอียดสถานะ
                  _buildStatusCard(),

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
            child: BottomNavBar(
              selectedIndex: 0,
            ), // ตั้งให้ 'Home' ถูกเลือก (ตามรูป)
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

  Widget _buildStatusCard() {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // รูปภาพ Rider
          Center(
            child: Image.asset(
              'assets/images/delivery_rider.png', // เปลี่ยนเป็น path รูปภาพจริง
              height: 150,
              errorBuilder: (context, error, stackTrace) {
                // Placeholder: Icon/Container แทนรูปภาพ
                return Container(
                  height: 150,
                  width: 150,
                  color: Colors.grey[200],
                  child: const Center(
                    child: Icon(
                      Icons.delivery_dining,
                      size: 80,
                      color: primaryGreenColor,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          // รายละเอียดคำสั่งซื้อ
          _buildDetailRow(
            label: 'Order',
            value: '#F123456',
            isOrderNumber: true,
          ),
          const SizedBox(height: 10),

          // รายการสินค้า
          _buildDetailRow(label: 'Sandwich', value: 'x1'),
          _buildDetailRow(label: 'Hamburger', value: 'x1'),
          const SizedBox(height: 10),

          // Earnings
          _buildDetailRow(
            label: 'Earnings',
            value: '\$25.50',
            isEarnings: true,
          ),
          const Divider(height: 30, thickness: 1, color: Colors.grey),

          // Payment Status
          const Text(
            'Payment status:',
            style: TextStyle(
              fontSize: 16,
              color: darkTextColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          _buildDetailRow(
            label: 'Pay with Credit',
            value: '\$25.50',
            isPayment: true,
          ),

          const SizedBox(height: 40),

          // ปุ่ม Food Received
          _buildActionButton(
            text: 'Food Received',
            color: primaryGreenColor,
            onPressed: () => print('Food Received Pressed'),
          ),
          const SizedBox(height: 10),

          // ปุ่ม Cancel Order
          _buildActionButton(
            text: 'Cancel Order',
            color: redButtonColor,
            onPressed: () => print('Cancel Order Pressed'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
    bool isOrderNumber = false,
    bool isEarnings = false,
    bool isPayment = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            color: isOrderNumber ? primaryGreenColor : darkTextColor,
            fontWeight: isOrderNumber || isEarnings
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            color: isEarnings ? primaryGreenColor : darkTextColor,
            fontWeight: isEarnings || isOrderNumber
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String text,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(vertical: 15),
          elevation: 5,
        ),
        child: Text(
          text,
          style: const TextStyle(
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
    // Rider/Customer Bottom NavBar (ใช้โครงสร้างเดียวกัน)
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
