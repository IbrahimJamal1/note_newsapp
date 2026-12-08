import 'dart:io';

import 'package:flutter/material.dart';
import 'package:note_newsapp/core/func/formatedate.dart';
import 'package:note_newsapp/core/theme/colors.dart';

Widget noteCard({
  required String title,
  required String description,
  required DateTime date,
  String? image,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (image != null && image.isNotEmpty) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              File(image),
              width: double.infinity,
              height: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  height: 150,
                  child: Center(child: Icon(Icons.broken_image_outlined)),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
        ],

        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),

        const SizedBox(height: 7),

        Text(
          description,
          style: const TextStyle(color: AppColors.textSecondary),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),

        const SizedBox(height: 10),

        Text(
          formatDate(date),
          style: const TextStyle(fontSize: 12, color: AppColors.accent),
        ),
      ],
    ),
  );
}
