import 'package:flutter/material.dart';
import 'dart:async';
import 'onboard_page.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => OnboardPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Màu nền sáng dễ nhìn
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🖼️ Hình ở phần đầu
            Image.asset(
              'assets/images/uth.jpg', // đường dẫn tới ảnh logo
              width: 180,
              height: 180,
            ),

            const SizedBox(height: 30),

            // 🧾 Tên ứng dụng
            const Text(
              'UTH SmartTasks',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),

            const SizedBox(height: 20),

            // ⏳ Loading
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
