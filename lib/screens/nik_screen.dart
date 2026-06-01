import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/api_service.dart';
import '../services/session_service.dart';
import 'dashboard_screen.dart';

class NikScreen extends StatefulWidget {

  const NikScreen({super.key});

  @override
  State<NikScreen> createState() =>
      _NikScreenState();
}

class _NikScreenState
    extends State<NikScreen> {

  final nikController =
  TextEditingController();

  bool loading = false;

  Future<void> submitNik() async {

    final email =
    await SessionService()
        .getEmail();

    if (email == null) return;

    setState(() {
      loading = true;
    });

    final result =
    await ApiService().post({

      "action": "checkNik",

      "email": email,

      "nik": nikController.text

    });

    if (result["success"] == true) {

      final user =
      UserModel.fromJson(
        result["data"],
      );

      await SessionService()
          .saveUser(
        nik: user.nik,
        nama: user.nama,
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              DashboardScreen(
                user: user,
              ),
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
          "Validasi NIK",
        ),
      ),

      body: Padding(

        padding:
        const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller:
              nikController,
              decoration:
              const InputDecoration(
                labelText: "NIK",
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            ElevatedButton(
              onPressed:
              loading
                  ? null
                  : submitNik,
              child:
              const Text("MASUK"),
            )

          ],
        ),
      ),
    );
  }
}