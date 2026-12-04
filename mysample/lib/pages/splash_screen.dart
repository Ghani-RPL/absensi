import 'package:flutter/material.dart';

import '../services/session_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {  
  void checkSession() async {
    await Future.delayed(const Duration(seconds: 3));

    // Cek apakah user sudah login
    final isLogin = await SessionService.isLogin();

    if (!mounted) return;

    if (isLogin) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    checkSession();
    return Scaffold(
      body: Center(
        child:Column(
          children: [
            Image.network(
              width: 100,
              height: 100,
              'https://cdn-icons-png.flaticon.com/512/3135/313571.png',
            ),
            SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        )
      )
    );
  }
}