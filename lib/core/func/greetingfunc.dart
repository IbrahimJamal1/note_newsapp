import 'package:flutter/material.dart';
import 'package:note_newsapp/core/theme/colors.dart';

Widget greeting() {
  final hour = DateTime.now().hour;

  String message;

  if (hour >= 5 && hour < 12) {
    message = 'Good morning !';
  } else if (hour >= 12 && hour < 17) {
    message = 'Good afternoon !';
  } else if (hour >= 17 && hour < 21) {
    message = 'Good evening !';
  } else {
    message = 'Good night !';
  }

  return Text(
    message,
    style: const TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: AppColors.primary,
    ),
  );
}
