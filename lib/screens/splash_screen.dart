import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.shopping_bag, color: Colors.pink, size: 80),
            SizedBox(height: 20),
            Text("ELSA Fashion", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("Thời trang phong cách của bạn", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
