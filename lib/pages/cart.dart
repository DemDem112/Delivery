import 'package:delivery/pages/userhomepage.dart';
import 'package:flutter/material.dart';
// ต้อง import หน้าอื่น ๆ ที่เกี่ยวข้องมาด้วย เช่น ProfilePage
// import 'package:delivery/pages/profilepage.dart';

// กำหนดสีหลักที่ใช้
const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม/สถานะ
const Color darkTextColor = Color(0xFF333333);
const Color cardColor = Color(0xFFEBEBEB); // สีเทาอ่อนสำหรับพื้นหลัง Card

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // 0: Progress, 1: Completed, 2: History
  int _selectedIndex = 0; // Index สำหรับ Tab Bar ภายในหน้า Cart

  // 📍 ฟังก์ชันสำหรับจัดการการแตะ BottomNavBar (Callback ที่ส่งไปยัง BottomNavBar)
  void _onBottomNavItemTapped(int index) {
    if (index == 0) {
      // ✅ การนำทางไปยัง UserHomePage (Home)
      // ใช้ pushAndRemoveUntil เพื่อล้าง stack การนำทางทั้งหมด และนำทางไปหน้าหลัก
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const UserHomePage()),
        (Route<dynamic> route) => false, // ลบทุก Route ที่มีอยู่
      );
    } else if (index == 3) {
      // Index 3 คือ CartPage ซึ่งเป็นหน้าปัจจุบัน (ไม่ต้องทำอะไร)
    } else {
      // สำหรับ Index อื่นๆ (Favorite, Location, Profile)
      print('Bottom Nav Item $index Tapped (Should navigate to the respective page)');
      
      // ตัวอย่างการนำทางไปหน้า Profile (Index 4)
      // if (index == 4) {
      //   Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfilePage()));
      // }
    }
  }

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
                  child: _buildAppBar(context),
                ),
                const SizedBox(height: 20),

                // หัวข้อ "Cart Delivery!"
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'Cart\nDelivery!',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                      height: 1.1,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // แท็บ Progress / Completed / History
                _buildTabBar(),
                const SizedBox(height: 20),

                // เนื้อหาส่วน Cart และ Ongoing ที่เปลี่ยนไปตามแท็บ
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: _buildCurrentTabContent(),
                  ),
                ),
                // เว้นที่ว่างสำหรับ BottomNavBar
                const SizedBox(height: 70), 
              ],
            ),
          ),

          // แถบนำทางด้านล่าง (Bottom Navigation Bar)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            // 📍 ส่งค่า selectedIndex และ onItemSelected เข้าไป
            child: BottomNavBar(
              selectedIndex: 3, // 📍 Index 3 คือ Cart ถูกเลือก
              onItemSelected: _onBottomNavItemTapped,
            ),
          ),
        ],
      ),
    );
  }

  // --- Widget Builders ---

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Icon คน (Profile) 
          const Icon(Icons.person_outline, color: Color(0xFF9C27B0), size: 30),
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

  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          _buildTabItem(title: 'Progress', index: 0),
          const SizedBox(width: 20),
          _buildTabItem(title: 'Completed', index: 1),
          const SizedBox(width: 20),
          _buildTabItem(title: 'History', index: 2),
        ],
      ),
    );
  }

  Widget _buildTabItem({required String title, required int index}) {
    final bool isSelected = index == _selectedIndex;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isSelected ? primaryGreenColor : Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          if (isSelected)
            Container(
              height: 3,
              width: title.length * 10, // ความกว้างโดยประมาณตามข้อความ
              color: primaryGreenColor,
            ),
        ],
      ),
    );
  }

  // แสดงเนื้อหาตามแท็บที่เลือก
  Widget _buildCurrentTabContent() {
    if (_selectedIndex == 0) {
      // Content สำหรับ Progress Tab
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCartSection(),
          const SizedBox(height: 40),
          _buildOngoingSection(),
          const SizedBox(height: 40),
        ],
      );
    } else if (_selectedIndex == 1) {
      return const Center(
        child: Text(
          'No completed orders.',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    } else {
      return const Center(
        child: Text(
          'No history available.',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }
  }

  Widget _buildCartSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Cart',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: darkTextColor,
          ),
        ),
        const SizedBox(height: 15),

        // รายการสินค้าใน Cart
        _buildCartItem(
          productName: 'Sandwich',
          price: 15.50,
          quantity: 1,
          status: 'Pending',
        ),
      ],
    );
  }

  Widget _buildCartItem({
    required String productName,
    required double price,
    required int quantity,
    required String status,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // รูปภาพ (ใช้ Icon แทนรูปภาพจริง)
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: cardColor, // ใช้สีเทาอ่อนสำหรับพื้นหลังรูป
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.asset(
              'assets/images/sandwich.png', // เปลี่ยนเป็น path รูปภาพจริง
              errorBuilder: (context, error, stackTrace) {
                // แสดง Icon แทนหากไม่มีไฟล์รูปภาพ
                return const Icon(Icons.fastfood, size: 50, color: Colors.grey);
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
                  productName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: darkTextColor,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Text('Price ', style: TextStyle(color: Colors.grey)),
                    Text(
                      '\$${price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: darkTextColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // จำนวนและสถานะ
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'x$quantity',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: darkTextColor,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: primaryGreenColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOngoingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ongoing',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: darkTextColor,
          ),
        ),
        const SizedBox(height: 15),

        // สถานะไม่มีการจัดส่ง
        Center(
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: const [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 100,
                    color: Colors.grey,
                  ), // กล่องพัสดุ
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: primaryPinkColor, // พื้นหลังสีชมพูอ่อน
                      child: Icon(Icons.close, color: Colors.red, size: 30),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'There is no delivery.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Widget สำหรับแถบนำทางด้านล่าง (Bottom Navigation Bar)
class BottomNavBar extends StatelessWidget {
  // ✅ แก้ไข: เพิ่ม property สำหรับการจัดการสถานะและการนำทาง
  final int selectedIndex;
  final Function(int) onItemSelected;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  // ฟังก์ชันสำหรับสร้าง Icon ในแถบนำทาง
  Widget _buildNavItem({
    required BuildContext context,
    required IconData icon,
    required int index,
    required bool isSpecial, // Home Icon จะมีพื้นหลังสีเขียว
  }) {
    final bool isSelected = index == selectedIndex;
    const Color primaryGreenColor = Color(0xFF00C853);

    return GestureDetector(
      onTap: () => onItemSelected(index), // เรียกใช้ callback
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          // ถ้าเป็นปุ่ม Home (Index 0) ให้เป็นสีเขียว
          color: isSpecial ? primaryGreenColor : Colors.transparent,
          shape: BoxShape.circle,
          boxShadow: isSpecial
              ? const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Icon(
          icon,
          // Home Icon (isSpecial) จะเป็นสีขาวเสมอ
          // Icon อื่นๆ: ถ้าถูกเลือก (isSelected) จะเป็นสีเขียว, ไม่งั้นเป็นสีเทา
          color: isSpecial
              ? Colors.white
              : (isSelected ? primaryGreenColor : Colors.grey),
          size: 30,
        ),
      ),
    );
  }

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
          // Home Icon (Index 0) - ปุ่มพิเศษ
          _buildNavItem(
            context: context,
            icon: Icons.home_outlined,
            index: 0,
            isSpecial: true,
          ),
          // Favorite Icon (Index 1)
          _buildNavItem(
            context: context,
            icon: Icons.favorite_border,
            index: 1,
            isSpecial: false,
          ),
          // Location Icon (Index 2)
          _buildNavItem(
            context: context,
            icon: Icons.location_on_outlined,
            index: 2,
            isSpecial: false,
          ),
          // Cart Icon (Index 3) - ถูกเลือก
          _buildNavItem(
            context: context,
            icon: Icons.shopping_cart_outlined,
            index: 3,
            isSpecial: false,
          ),
          // Profile Icon (Index 4)
          _buildNavItem(
            context: context,
            icon: Icons.person_outline,
            index: 4,
            isSpecial: false,
          ),
        ],
      ),
    );
  }
}