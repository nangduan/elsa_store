import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Thông tin cá nhân")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            CircleAvatar(radius: 50, backgroundImage: AssetImage('assets/images/avatar.png')),
            SizedBox(height: 20),
            Text("Tên: Lê Năng Duẫn", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("Email: duanle@example.com"),
            Text("Địa chỉ: Hà Tĩnh, Việt Nam"),
          ],
        ),
      ),
    );
  }
}
