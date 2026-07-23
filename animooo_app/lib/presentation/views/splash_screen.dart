import 'dart:async';
import 'package:animooo_app/consts/app_colors.dart';
import 'package:animooo_app/presentation/views/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_splash_screen/flutter_splash_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _hideSplashScreen();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    Future.delayed(const Duration(milliseconds: 3600), () {
      FlutterSplashScreen.hide();
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LogInScreen()),
      );
    });
  }

  Future<void> _hideSplashScreen() async {
    Future.delayed(const Duration(milliseconds: 1500), () {
      FlutterSplashScreen.hide();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,
      body: Center(
        child: SizedBox(
          width: 200,
          height: 200,
          child: Image.asset('assets/splash.jpg', fit: BoxFit.cover),
        ),
      ),
    );
  }
}
