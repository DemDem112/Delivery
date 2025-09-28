// lib/riderhomepage.dart
import 'package:flutter/material.dart';

// กำหนดสีหลักที่ใช้
const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม
const Color darkTextColor = Color(0xFF333333);
const Color cardColor = Color(0xFFEBEBEB); // สีเทาอ่อนสำหรับพื้นหลัง Card

class RiderHomePage extends StatelessWidget {
  const RiderHomePage({super.key});

  // ข้อมูลคำสั่งซื้อจำลอง
  final List<Map<String, dynamic>> orders = const [
    {
      'name': 'Sandwich & Ham...',
      'price': 25.50,
      'orderFrom': '@user123',
      'image': 'assets/images/sandwich.png', // Placeholder
    },
    {
      'name': 'Hamburger',
      'price': 23.45,
      'orderFrom': '@user123',
      'image': 'assets/images/hamburger.png', // Placeholder
    },
    // สามารถเพิ่มคำสั่งซื้ออื่นๆ
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // พื้นหลังสีชมพูอ่อน
      backgroundColor: primaryPinkColor,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // AppBar (ปุ่ม Profile และ Grid Icon)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: _buildAppBar(),
                ),
                const SizedBox(height: 20),

                // หัวข้อ "Order Food Delivery!"
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'Order Food\nDelivery!',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                      height: 1.1,
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Search Bar
                _buildSearchBar(),
                const SizedBox(height: 30),

                // หัวข้อ "Order"
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'Order',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                // รายการคำสั่งซื้อ
                Expanded(child: _buildOrderList()),
              ],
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

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Icon คน (Profile) - สังเกตว่าในรูปนี้ใช้ Icon สีม่วงสำหรับ Profile
          const Icon(Icons.person_outline, color: darkTextColor, size: 30),
          // Icon Grid
          IconButton(
            icon: const Icon(Icons.grid_view, color: darkTextColor, size: 30),
            onPressed: () {
              print('Grid View Pressed');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: const TextField(
          decoration: InputDecoration(
            hintText: 'Search',
            prefixIcon: Icon(Icons.search, color: Colors.grey),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 15.0),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderList() {
    return ListView.builder(
      padding: const EdgeInsets.only(
        left: 20.0,
        right: 20.0,
        bottom: 80.0,
      ), // Padding สำหรับ Bottom Nav
      itemCount: orders.length,
      itemBuilder: (context, index) {
        return _buildOrderItem(
          name: orders[index]['name'],
          price: orders[index]['price'],
          orderFrom: orders[index]['orderFrom'],
          imagePath: orders[index]['image'],
        );
      },
    );
  }

  Widget _buildOrderItem({
    required String name,
    required double price,
    required String orderFrom,
    required String imagePath,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Container(
        padding: const EdgeInsets.all(10),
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
            // รูปภาพ
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback: ใช้ Icon เมื่อไม่พบรูปภาพจริง
                  return const Center(
                    child: Icon(Icons.fastfood, size: 50, color: Colors.grey),
                  );
                },
              ),
            ),
            const SizedBox(width: 15),

            // รายละเอียดสินค้า
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Order from $orderFrom',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '\$${price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: primaryGreenColor,
                    ),
                  ),
                ],
              ),
            ),

            // ปุ่ม Accept และ View
            Column(
              children: [
                _buildActionButton(
                  text: 'Accept',
                  color: primaryGreenColor,
                  onPressed: () => print('Accepted $name'),
                ),
                const SizedBox(height: 8),
                _buildActionButton(
                  text: 'View',
                  color: Colors.grey[400]!,
                  onPressed: () => print('View $name'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String text,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 80,
      height: 35,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: EdgeInsets.zero,
          elevation: 3,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: (color == primaryGreenColor) ? Colors.white : darkTextColor,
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
