import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_inventory/screens/login_screen/LoginScreen.dart';
import 'package:smart_inventory/screens/home_screen/HomeScreen.dart';
import 'package:smart_inventory/utils/color_palette.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final bool isGuest = prefs.getBool('isGuest') ?? false;

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        if (isLoggedIn || isGuest) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              ColorPalette.primary,
              ColorPalette.primaryContainer,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo with icon instead of image
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorPalette.surface,
                  boxShadow: [
                    BoxShadow(
                      color: ColorPalette.shadow.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.inventory_2_rounded,
                  size: 60,
                  color: ColorPalette.primary,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // App title
              Text(
                'Smart Inventory',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: ColorPalette.onPrimary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              
              const SizedBox(height: 8),
              
              Text(
                'Manage your inventory intelligently',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: ColorPalette.onPrimary.withOpacity(0.8),
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 50),
              
              // Loading indicator
              const CircularProgressIndicator(
                color: ColorPalette.surface,
                strokeWidth: 3,
              ),
              
              const SizedBox(height: 16),
              
              Text(
                'Loading...',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: ColorPalette.onPrimary.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}