import 'package:flutter/material.dart';
import 'package:note_newsapp/core/theme/colors.dart';

Widget headerpage() {
  return Column(
    children: [
      const SizedBox(height: 35),

      Center(
        child: Container(
          height: 85,
          width: 85,
          decoration: BoxDecoration(
            color: AppColors.secondary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(25),
          ),
          child: const Icon(
            Icons.menu_book_outlined,
            size: 45,
            color: AppColors.primary,
          ),
        ),
      ),

      const SizedBox(height: 30),

      const Center(
        child: Text(
          'Welcome Back!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      ),

      const SizedBox(height: 10),

      const Center(
        child: Text(
          'Login to continue using NoteFlow',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: AppColors.textSecondary),
        ),
      ),

      const SizedBox(height: 30),
    ],
  );
}
