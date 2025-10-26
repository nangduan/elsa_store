import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chi tiết sản phẩm")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset('assets/images/product_0.png', height: 250),
            const SizedBox(height: 12),
            const Text("Đầm công sở dáng dài", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text("Chất liệu: Cotton cao cấp"),
            const SizedBox(height: 8),
            const Text("Giá: 599.000đ", style: TextStyle(color: Colors.pink, fontSize: 18)),
            const Spacer(),
            CustomButton(text: "Thêm vào giỏ hàng", onPressed: () => Navigator.pushNamed(context, '/cart')),
          ],
        ),
      ),
    );
  }
}
