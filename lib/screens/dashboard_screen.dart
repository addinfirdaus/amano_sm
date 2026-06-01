import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/session_service.dart';
import 'nik_screen.dart';

class DashboardScreen
    extends StatelessWidget {

  final UserModel user;

  const DashboardScreen({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title:
        const Text("Dashboard"),

        actions: [

          IconButton(

            onPressed: () async {

              await SessionService()
                  .clearUser();

              if (context.mounted) {

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const NikScreen(),
                  ),
                      (route) => false,
                );

              }
            },

            icon:
            const Icon(Icons.logout),

          )

        ],
      ),

      body: Padding(

        padding:
        const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(
              "Nama : ${user.nama}",
            ),

            Text(
              "NIK : ${user.nik}",
            ),

            Text(
              "Bagian : ${user.bagian}",
            ),

            Text(
              "Jabatan : ${user.jabatan}",
            ),

            const SizedBox(
              height: 30,
            ),

            ElevatedButton(
              onPressed: () {},
              child: const Text(
                "Mulai Patroli",
              ),
            ),

          ],
        ),
      ),
    );
  }
}