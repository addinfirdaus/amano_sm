import 'package:flutter/material.dart';

import '../services/session_service.dart';
import 'login_screen.dart';
import 'nik_screen.dart';

class SplashScreen extends StatefulWidget {

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {

    super.initState();

    checkSession();

  }

  Future<void> checkSession() async {

    await Future.delayed(
      const Duration(seconds: 2),
    );

    final session =
    SessionService();

    final email =
    await session.getEmail();

    if (!mounted) return;

    if (email == null) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const LoginScreen(),
        ),
      );

    } else {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const NikScreen(),
        ),
      );

    }
  }

  @override
  Widget build(BuildContext context) {

    return const Scaffold(
      body: Center(
        child: Text(
          "AMANO MOBILE",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}