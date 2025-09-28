// lib/editaddress.dart
import 'package:flutter/material.dart';

// กำหนดสีหลักที่ใช้ (ควรจะกำหนดในไฟล์ theme หรือ constants แยกต่างหาก)
const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม
const Color darkTextColor = Color(0xFF333333);

class EditAddressPage extends StatefulWidget {
  const EditAddressPage({super.key});

  @override
  State<EditAddressPage> createState() => _EditAddressPageState();
}

class _EditAddressPageState extends State<EditAddressPage> {
  // ค่าสำหรับ Dropdown (จำลองข้อมูล)
  String? _selectedProvince;
  String? _selectedCity;
  String? _selectedPostalCode;

  final List<String> provinces = [
    'Bangkok',
    'Chiang Mai',
    'Phuket',
    'Khon Kaen',
  ];
  final List<String> cities = ['District A', 'District B', 'District C'];
  final List<String> postalCodes = ['10120', '50000', '83000', '40000'];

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
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // AppBar (ปุ่มย้อนกลับและชื่อหน้า)
                  _buildAppBar(context, 'Add new Address'),
                  const SizedBox(height: 30),

                  // ฟอร์มกรอกข้อมูล
                  _buildAddressForm(),

                  const SizedBox(height: 40),

                  // ปุ่ม Save
                  _buildSaveButton(),

                  // ช่องว่างให้ Bottom Nav Bar
                  SizedBox(height: size.height * 0.15),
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
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: darkTextColor),
            onPressed: () => Navigator.pop(context),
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

  Widget _buildAddressForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Place name
        _buildInputField(label: 'Place name', hint: 'e.g., Home, Office'),

        const SizedBox(height: 20),

        // 2. Street
        _buildInputField(label: 'Street', hint: 'e.g., 742 Evergreen Terrace'),

        const SizedBox(height: 20),

        // 3. Province (Dropdown)
        _buildDropdownField(
          label: 'Province',
          value: _selectedProvince,
          items: provinces,
          onChanged: (newValue) {
            setState(() {
              _selectedProvince = newValue;
            });
          },
        ),

        const SizedBox(height: 20),

        // 4. City (Dropdown)
        _buildDropdownField(
          label: 'City',
          value: _selectedCity,
          items: cities,
          onChanged: (newValue) {
            setState(() {
              _selectedCity = newValue;
            });
          },
        ),

        const SizedBox(height: 20),

        // 5. Postal Code (Dropdown)
        _buildDropdownField(
          label: 'PostalCode',
          value: _selectedPostalCode,
          items: postalCodes,
          onChanged: (newValue) {
            setState(() {
              _selectedPostalCode = newValue;
            });
          },
        ),
      ],
    );
  }

  Widget _buildInputField({required String label, required String hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: darkTextColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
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
          child: TextField(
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
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: darkTextColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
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
          child: DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
            ),
            value: value,
            hint: const Text('Select...'),
            icon: const Icon(Icons.arrow_drop_down, color: darkTextColor),
            items: items.map((String item) {
              return DropdownMenuItem<String>(value: item, child: Text(item));
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0.0),
      child: ElevatedButton(
        onPressed: () {
          // Logic สำหรับบันทึกที่อยู่ใหม่
          print('Save Address Button Pressed');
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
          'Save',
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
          _buildNavItem(Icons.home_outlined, 'Home', 0),
          _buildNavItem(Icons.favorite_border, 'Favorite', 1),
          _buildNavItem(
            Icons.location_on,
            'Address',
            2,
          ), // ใช้ไอคอนทึบเมื่อถูกเลือก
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
