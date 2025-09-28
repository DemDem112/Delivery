import 'package:flutter/material.dart';
import 'detail.dart'; // **สำคัญ: Import หน้า DetailPage**
import 'cart.dart'; // **✅ เพิ่ม: Import หน้า CartPage**
import 'profile.dart'; // **✅ เพิ่ม: Import หน้า ProfilePage**

// กำหนดสีหลักที่คล้ายกับในรูปภาพ
const Color primaryColor = Color(0xFFFEE8E5); // สีชมพูอ่อนด้านข้าง
const Color darkTextColor = Color(0xFF333333);
const Color accentColor = Color(0xFFFF9800); // สีส้ม/เหลืองสำหรับปุ่มบวก
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม (อ้างอิงจาก ProfilePage)

// ข้อมูลจำลองสำหรับรายการอาหาร
class FoodItem {
  final String name;
  final String imageUrl;
  final double startingPrice;

  FoodItem(this.name, this.imageUrl, this.startingPrice);
}

final List<FoodItem> menuItems = [
  FoodItem('Sandwich', 'assets/images/sandwich_main.png', 15.50),
  FoodItem('Hamburger', 'assets/images/hamburger.png', 19.99),
  FoodItem('Sandwich', 'assets/images/sandwich_tuna.png', 14.50),
];

// 📍 ปรับปรุง: เปลี่ยนเป็น StatefulWidget เพื่อจัดการ Selected Index
class UserHomePage extends StatefulWidget {
  const UserHomePage({super.key});

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  // 📍 Index 0 คือ Home Page
  int _selectedIndex = 0;

  // 📍 ฟังก์ชันสำหรับการจัดการการนำทางเมื่อแตะที่ Navigation Item
  void _onItemTapped(int index) {
    if (index == _selectedIndex) return; // ถ้ากดหน้าเดิม ไม่ต้องทำอะไร

    // 📍 การนำทางไปยังหน้าต่างๆ
    Widget? targetPage;
    if (index == 0) {
      // Home (อยู่หน้านี้แล้ว, ไม่ต้องทำอะไร, หรืออาจจะ ScrollToTop)
      return;
    } else if (index == 3) {
      targetPage = const CartPage();
    } else if (index == 4) {
      targetPage = const ProfilePage();
    } else {
      // สำหรับ Favorite (1) และ Location (2) ที่ยังไม่มีหน้าจริง
      setState(() {
         _selectedIndex = index;
      });
      return;
    }

    // ใช้ Navigator.pushReplacement เพื่อแทนที่หน้าปัจจุบัน (ยกเว้น Home)
    // หรือใช้ Navigator.push สำหรับ Cart/Profile ถ้าต้องการให้สามารถกด Back กลับมาหน้า Home ได้
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => targetPage!),
    ).then((_) {
      // เมื่อ pop กลับมา ให้ตั้งค่า selected index กลับเป็น 0 (Home)
      // การใช้งาน BottomNavigationBar ในแอปจริงมักจะมีการจัดการ
      // ด้วย BottomNavigationBarShell หรือ index ที่เป็น global state
      setState(() {
        _selectedIndex = 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // ใช้ MediaQuery เพื่อให้สามารถอ้างถึงขนาดหน้าจอ
    final size = MediaQuery.of(context).size;

    return Scaffold(
      // 📍 ปรับปรุง: ใช้ Scaffold's bottomNavigationBar โดยตรง
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          // 0: Home (ถูกเลือก)
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          // 1: Favorite
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          // 2: Location
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            activeIcon: Icon(Icons.location_on),
            label: 'Location',
          ),
          // 3: Cart
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          // 4: Profile
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        // 📍 ปรับปรุง: การตั้งค่าสีให้เหมือนกับที่คุณสร้างเอง
        selectedItemColor: primaryGreenColor, 
        unselectedItemColor: Colors.grey, 
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed, // ทำให้เห็น Icon และ Label ทั้งหมด
        backgroundColor: Colors.white,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
      ),
      // กำหนดสีพื้นหลังหลักที่เหมือนมีส่วนโค้งมนด้านล่าง
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // พื้นหลังสีชมพูอ่อนที่ด้านข้าง
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: size.width * 0.1, // ประมาณความกว้างของแถบด้านข้าง
              color: primaryColor,
            ),
          ),
          // ส่วนเนื้อหาหลัก
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ส่วนหัว (User Icon และ Grid Icon)
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0, right: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // 📍 เพิ่ม GestureDetector เพื่อนำทางไป Profile จาก Icon ด้านบน
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfilePage()));
                          },
                          child: const Icon(
                            Icons.person_outline,
                            size: 30,
                            color: darkTextColor,
                          ),
                        ),
                        const Icon(
                          Icons.apps_rounded,
                          size: 30,
                          color: darkTextColor,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ข้อความ "Good Food Delivery!"
                  const Text(
                    'Good Food',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w600,
                      color: darkTextColor,
                    ),
                  ),
                  const Text(
                    'Delivery!',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w600,
                      color: darkTextColor,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // แถบค้นหา
                  Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: TextStyle(color: Colors.grey),
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 15.0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // หัวข้อ "Menu"
                  const Text(
                    'Menu',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // รายการสินค้า
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: FoodCard(item: menuItems[0])),
                      const SizedBox(width: 15),
                      Expanded(child: FoodCard(item: menuItems[1])),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: FoodCard(
                          item: menuItems[2],
                          isCircle: true,
                        ),
                      ),
                      const SizedBox(width: 15),
                      const Expanded(
                        child: SizedBox(), // ใช้วิดเจ็ตว่าง
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ), // ไม่ต้องเว้นเยอะ เพราะ Scaffold จัดการ Bottom Bar ให้แล้ว
                ],
              ),
            ),
          ),
          // 📍 ลบ Positioned BottomNavBar ออก เพราะใช้ Scaffold.bottomNavigationBar แล้ว
        ],
      ),
    );
  }
}

// Widget สำหรับการแสดงรายการอาหาร (FoodCard) ยังคงเดิม
class FoodCard extends StatelessWidget {
  final FoodItem item;
  final bool isCircle;

  const FoodCard({required this.item, this.isCircle = false, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // นำทางไปยัง DetailPage เมื่อกดที่ FoodCard
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProductDetailPage()),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  height: isCircle ? 100 : 120,
                  width: isCircle ? 100 : double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: isCircle
                        ? BorderRadius.circular(50)
                        : BorderRadius.circular(10),
                  ),
                  child: isCircle
                      ? const Icon(
                          Icons.food_bank,
                          size: 50,
                          color: Colors.grey,
                        )
                      : const Icon(
                          Icons.fastfood,
                          size: 70,
                          color: Colors.grey,
                        ),
                ),
              ),
              Text(
                item.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: darkTextColor,
                ),
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Starting From',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      Text(
                        '\$${item.startingPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      print('Added ${item.name} to cart from home!');
                    },
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: accentColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
            ],
          ),
        ),
      ),
    );
  }
}