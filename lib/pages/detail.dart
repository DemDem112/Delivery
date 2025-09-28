// lib/detail.dart
import 'package:flutter/material.dart';

// กำหนดสีหลักที่ใช้
const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม
const Color primaryYellowColor = Color(0xFFFFC107); // สีเหลืองสำหรับปุ่มนับ
const Color darkTextColor = Color(0xFF333333);

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _itemCount = 1; // จำนวนสินค้าเริ่มต้น

  void _incrementCount() {
    setState(() {
      _itemCount++;
    });
  }

  void _decrementCount() {
    setState(() {
      if (_itemCount > 1) {
        _itemCount--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: primaryPinkColor,
      body: Stack(
        children: [
          // ส่วนหลักของเนื้อหา
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // AppBar (ปุ่มย้อนกลับและปุ่ม Favorite)
                _buildAppBar(context),

                // ส่วนแสดงรูปภาพสินค้า
                SizedBox(
                  height:
                      size.height *
                      0.45, // กำหนดความสูงสำหรับรูปภาพและส่วนที่เกี่ยวข้อง
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // วงกลมสีขาวด้านหลังรูปภาพ
                      Container(
                        width: size.width * 0.8,
                        height: size.width * 0.8,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                      ),

                      // รูปภาพสินค้า (ใช้ Image.asset หรือ Image.network ตามจริง)
                      // ในที่นี้ใช้ Container/Icon จำลองเพื่อแสดงตำแหน่ง
                      Positioned(
                        top: 20,
                        child: Image.asset(
                          'assets/images/hamburger.png', // เปลี่ยนเป็น path รูปภาพจริง
                          // เนื่องจากไม่มีไฟล์ภาพให้ใช้จริง ผมจะใช้ Icon/Placeholder แทน
                          // แต่ถ้ามีรูปจริงให้ใช้ตามนี้:
                          // width: size.width * 0.75,
                          // fit: BoxFit.contain,

                          // Placeholder Icon สำหรับโค้ดตัวอย่าง
                          fit: BoxFit.cover,
                          height: size.width * 0.75,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.fastfood,
                              size: 180,
                              color: Colors.grey,
                            );
                          },
                        ),
                      ),

                      // ปุ่มเพิ่ม/ลดจำนวนสินค้า
                      Positioned(bottom: 0, child: _buildQuantityButtons()),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // รายละเอียดสินค้า (ชื่อ ราคา และเวลาจัดส่ง)
                _buildProductDetails(),

                // ช่องว่างสำหรับเนื้อหาเพิ่มเติม (รายละเอียด, คำอธิบาย)
                const Spacer(),

                // ปุ่ม Add to Card
                _buildAddToCartButton(),

                const SizedBox(height: 20),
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
      padding: const EdgeInsets.only(
        top: 16.0,
        left: 16.0,
        right: 16.0,
        bottom: 8.0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: darkTextColor),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border, color: darkTextColor),
            onPressed: () {
              print('Favorite Button Pressed');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      decoration: BoxDecoration(
        color: primaryYellowColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: _decrementCount,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              child: Text(
                '-',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: darkTextColor,
                ),
              ),
            ),
          ),
          Text(
            '$_itemCount',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: darkTextColor,
            ),
          ),
          GestureDetector(
            onTap: _incrementCount,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              child: Text(
                '+',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: darkTextColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductDetails() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Hamburger',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: darkTextColor,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Delivery in 20 Min',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),

          Text(
            '\$${19.99 * _itemCount}', // แสดงราคาตามจำนวน
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: primaryGreenColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddToCartButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: ElevatedButton(
        onPressed: () {
          // Logic สำหรับเพิ่มสินค้าลงในตะกร้า
          print('Add to Card Button Pressed. Quantity: $_itemCount');
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreenColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(vertical: 20),
          elevation: 5,
        ),
        child: const Text(
          'Add to Card',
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
