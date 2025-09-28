import 'package:flutter/material.dart';
import 'userhomepage.dart'; // สำหรับนำทางไปยังหน้าหลัก
import 'cart.dart'; // สำหรับนำทางไปยังหน้ารถเข็น
import 'editprofile.dart'; // ✅ นำเข้าหน้า Edit Profile

const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม
const Color darkTextColor = Color(0xFF333333);

// ฟังก์ชันนำทางไปยัง EditProfilePage (ย้ายขึ้นมาเพื่อความชัดเจน)
void _navigateToEditProfile(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const EditProfilePage()),
  );
}

// 📍 ปรับปรุง: เปลี่ยน ProfilePage เป็น StatefulWidget เพื่อจัดการ Selected Index
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // 📍 ปรับปรุง: Index 4 คือ Profile Page (ตามการจัดเรียงใน BottomNavBar)
  int _selectedIndex = 4;

  // 📍 ปรับปรุง: รายการหน้าต่างๆ ที่ Navigation Bar จะสลับไป
  // ในแอปจริง, ควรใช้ List<Widget> _pages = [...]
  // แต่ในตัวอย่างนี้จะใช้ฟังก์ชันนำทางแทน
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // 📍 ปรับปรุง: การนำทางที่เหมาะสมกับ Bottom Bar
    switch (index) {
      case 0: // Home
        // ใช้ pushAndRemoveUntil เพื่อล้าง Stack ของหน้าทั้งหมด
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const UserHomePage()),
          (Route<dynamic> route) => false,
        );
        break;
      case 3: // Cart
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CartPage()),
        );
        break;
      case 4: // Profile (หน้าปัจจุบัน)
        // ไม่ต้องทำอะไร หรืออาจจะเลื่อนกลับไปด้านบนของหน้า
        break;
      // case 1, 2: Favorite, Location (ไม่มีหน้าจริง, ไม่ทำอะไร)
    }
  }

  @override
  Widget build(BuildContext context) {
    // 📍 ปรับปรุง: ใช้ Scaffold's bottomNavigationBar โดยตรง
    return Scaffold(
      backgroundColor: Colors.white,
      // 📍 ปรับปรุง: BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        // 📍 การปรับปรุงหลัก: ใช้ BottomNavigationBar Widget
        items: const <BottomNavigationBarItem>[
          // 0: Home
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
        currentIndex: _selectedIndex, // ตั้งค่า Index ปัจจุบัน
        selectedItemColor: primaryGreenColor, // สีสำหรับไอคอนที่ถูกเลือก
        unselectedItemColor: Colors.grey, // สีสำหรับไอคอนที่ไม่ได้ถูกเลือก
        onTap: _onItemTapped, // ฟังก์ชันที่เรียกเมื่อมีการกด
        type: BottomNavigationBarType.fixed, // ทำให้ทุกรายการมีขนาดคงที่
        backgroundColor: Colors.white, // สีพื้นหลัง
        elevation: 10, // เงา
      ),
      body: Stack(
        // ... (ส่วนของ Stack และ Positioned สำหรับพื้นหลังสีชมพูยังคงอยู่)
        children: [
          // พื้นหลังสีชมพูอ่อนทางด้านขวาและด้านล่าง (ตามลักษณะ UI เดิม)
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.1,
              color: primaryPinkColor,
            ),
          ),
          // 📍 ลบ Container สีชมพูสำหรับด้านล่างออก เนื่องจากตอนนี้ใช้ bottomNavigationBar
          // Positioned(
          //   left: 0,
          //   right: 0,
          //   bottom: 0,
          //   child: Container(
          //     height: 100,
          //     color: primaryPinkColor,
          //   ),
          // ),
          
          // เนื้อหาหลักของหน้า
          SafeArea(
            child: SingleChildScrollView( // 📍 เพิ่ม SingleChildScrollView เพื่อป้องกัน Overflow
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // AppBar (ปุ่มย้อนกลับและชื่อหน้า)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 10.0,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_back_ios,
                            color: darkTextColor,
                          ),
                          onPressed: () {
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
                        const SizedBox(width: 48),
                      ],
                    ),
                  ),
                  const SizedBox(height: 50),

                  // ... (ส่วนของรูปโปรไฟล์และข้อมูลยังคงอยู่)
                  const Center(
                    child: CircleAvatar(
                      radius: 70,
                      backgroundColor: darkTextColor,
                      child: Icon(
                        Icons.person_outline,
                        size: 90,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  const Text(
                    'Username:',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const Text(
                    'User123',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 50.0,
                      vertical: 8.0,
                    ),
                    child: Divider(color: Colors.grey, thickness: 1),
                  ),

                  const Text(
                    'Email',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const Text(
                    'user1@example.com',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // ปุ่ม Edit Profile
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: ElevatedButton(
                      onPressed: () => _navigateToEditProfile(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreenColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        elevation: 5,
                      ),
                      child: const Text(
                        'Edit Profile',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  // ช่องว่างด้านล่างเพื่อให้ไม่ติด BottomNavigationBar มากเกินไป
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}