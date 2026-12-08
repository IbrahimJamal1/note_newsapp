import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:note_newsapp/core/func/greetingfunc.dart';
import 'package:note_newsapp/core/theme/colors.dart';
import 'package:note_newsapp/core/func/getuser.dart';

Widget headerhome() {
  final auth = FirebaseAuth.instance;

  return FutureBuilder(
    future: getUserData(),
    builder: (context, snapshot) {
      final name = snapshot.data?.name ?? 'User';

      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  greeting(),

                  const SizedBox(height: 5),

                  Text(
                    'Welcome $name 👋',
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),

              IconButton(
                onPressed: () async {
                  await auth.signOut();
                  Navigator.pushReplacementNamed(context, 'login');
                },
                icon: const Icon(
                  Icons.logout_outlined,
                  color: AppColors.error,
                  size: 30,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),
        ],
      );
    },
  );
}
