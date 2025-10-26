import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Giỏ hàng")),
      body: Column(
        children: [
          ListTile(
            leading: Image.asset('assets/images/product_0.png'),
            title: const Text("Đầm công sở dáng dài"),
            subtitle: const Text("599.000đ"),
            trailing: const Icon(Icons.delete_outline),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: CustomButton(text: "Thanh toán", onPressed: () {}),
          )
        ],
      ),
    );
  }
}
