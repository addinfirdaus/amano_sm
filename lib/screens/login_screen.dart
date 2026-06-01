import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../services/auth_service.dart';
import '../services/session_service.dart';
import 'nik_screen.dart';

class LoginScreen extends StatefulWidget {

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  bool loading = false;

  Future<void> loginGoogle() async {

    setState(() {
      loading = true;
    });

    final google =
    AuthService();

    final account =
    await google.signIn();

    if (account == null) {

      setState(() {
        loading = false;
      });

      return;
    }

    final email =
        account.email;

    final api =
    ApiService();

    final result =
    await api.post({

      "action": "checkEmail",

      "email": email

    });

    if (result["success"] == true) {

      await SessionService()
          .saveEmail(email);

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const NikScreen(),
        ),
      );

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            result["message"],
          ),
        ),
      );
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Login Amano",
        ),
      ),

      body: Center(
        child: ElevatedButton.icon(
          onPressed:
          loading ? null : loginGoogle,
          icon: const Icon(
            Icons.login,
          ),
          label: const Text(
            "Login Google",
          ),
        ),
      ),
    );
  }
}