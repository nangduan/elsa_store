import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Đăng nhập")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(label: "Email", controller: emailController),
            const SizedBox(height: 12),
            CustomTextField(label: "Mật khẩu", obscure: true, controller: passwordController),
            const SizedBox(height: 20),
            CustomButton(
              text: "Đăng nhập",
              onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
            ),
            TextButton(
              onPressed: () {},
              child: const Text("Quên mật khẩu?"),
            )
          ],
        ),
      ),
    );
  }
}
