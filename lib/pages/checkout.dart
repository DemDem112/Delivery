// lib/checkout.dart
import 'package:flutter/material.dart';

// กำหนดสีหลักที่ใช้
const Color primaryPinkColor = Color(0xFFFEE8E5); // สีชมพูอ่อน
const Color primaryGreenColor = Color(0xFF00C853); // สีเขียวสำหรับปุ่ม
const Color darkTextColor = Color(0xFF333333);
const Color cardColor = Color(0xFFEBEBEB); // สีเทาอ่อนสำหรับพื้นหลัง Card/Input

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String? _selectedPaymentMethod = 'Credit';
  final List<String> paymentMethods = ['Credit', 'Debit', 'Cash on Delivery'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryPinkColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // AppBar (ปุ่มย้อนกลับ)
              _buildAppBar(context),
              const SizedBox(height: 20),

              // 1. ส่วน Address
              _buildAddressSection(),
              const SizedBox(height: 30),

              // 2. ส่วน Detail (รายการสินค้า)
              _buildDetailSection(),
              const SizedBox(height: 30),

              // 3. ส่วน Payment by
              _buildPaymentSection(),
              const SizedBox(height: 70),

              // 4. ปุ่ม Buy
              _buildBuyButton(),
              const SizedBox(height: 20),
            ],
          ),
        ),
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

  Widget _buildAddressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Address',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: darkTextColor,
          ),
        ),
        const SizedBox(height: 15),

        Container(
          padding: const EdgeInsets.all(15),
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
          child: Column(
            children: [
              _buildAddressItem(
                icon: Icons.home_outlined,
                text:
                    '742 Evergreen Terrace Springfield, IL 62704 United States',
              ),
              const Divider(color: Colors.grey, height: 1),
              _buildAddressItem(
                icon: Icons.call_outlined,
                text: '089-xxxx-xxx',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAddressItem({required IconData icon, required String text}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Icon(icon, color: darkTextColor),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16, color: darkTextColor),
            ),
          ),
          const Icon(Icons.arrow_forward_ios, color: darkTextColor, size: 16),
        ],
      ),
    );
  }

  Widget _buildDetailSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Detail',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: darkTextColor,
          ),
        ),
        const SizedBox(height: 15),

        // รายการสินค้า (ใช้ Card/Container)
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              // รูปภาพสินค้า
              Container(
                width: 80,
                height: 60,
                // Placeholder Icon สำหรับโค้ดตัวอย่าง
                child: Image.asset(
                  'assets/images/sandwich.png', // เปลี่ยนเป็น path รูปภาพจริง
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.fastfood,
                      size: 50,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
              const SizedBox(width: 15),

              // รายละเอียดสินค้า
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Sandwich',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: darkTextColor,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text('Price', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),

              // จำนวนและราคา
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text(
                    'x1',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '\$15.50',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // สามารถเพิ่มรายการอื่นๆ ได้ที่นี่
      ],
    );
  }

  Widget _buildPaymentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Payment by',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: darkTextColor,
          ),
        ),
        const SizedBox(height: 15),

        // Dropdown สำหรับช่องทางการชำระเงิน
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(30),
          ),
          child: DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.credit_card, color: darkTextColor),
              border: InputBorder.none,
              isDense: true,
            ),
            value: _selectedPaymentMethod,
            items: paymentMethods.map((String method) {
              return DropdownMenuItem<String>(
                value: method,
                child: Text(method),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                _selectedPaymentMethod = newValue;
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBuyButton() {
    return ElevatedButton(
      onPressed: () {
        // Logic สำหรับยืนยันการซื้อ
        print('Buy Button Pressed. Payment Method: $_selectedPaymentMethod');
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGreenColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(vertical: 20),
        elevation: 5,
      ),
      child: const Text(
        'Buy',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
