import 'package:flutter/material.dart';
import 'package:note_newsapp/core/theme/colors.dart';

Widget headerpage() {
  return Column(
    children: [
      const Text(
        'Create Account',
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),

      const SizedBox(height: 10),

      const Text(
        'Create your account and start using NoteFlow.',
        style: TextStyle(fontSize: 15, color: AppColors.textSecondary),
      ),

      const SizedBox(height: 38),
    ],
  );
}
