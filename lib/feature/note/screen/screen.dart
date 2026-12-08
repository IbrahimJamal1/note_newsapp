import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_newsapp/core/service/selectdate.dart';
import 'package:note_newsapp/core/service/uploadimage.dart';
import 'package:note_newsapp/core/theme/colors.dart';
import 'package:note_newsapp/core/validation/inputvalid.dart';
import 'package:note_newsapp/core/widget/showmessage.dart';
import 'package:note_newsapp/feature/note/cubit/addnote_cubit.dart';
import 'package:note_newsapp/feature/note/widget/InputDecoration.dart';

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  DateTime? dateTime ;
  final addnotekey = GlobalKey<FormState>();
  File? imagepath;

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    imagepath = null;
    dateTime = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'Add New Note',
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: AppColors.primary),
      ),

      body: BlocConsumer<noteCubit, noteState>(
        listener: (context, state) {
          if (state is noteSuccess) {
            showMessage(
              context,
              message: state.successMessage,
              isSuccess: true,
            );
            Navigator.pop(context);
          } else if (state is noteFailure) {
            print(state.error);
            showMessage(context, message: state.error, isSuccess: false);
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: addnotekey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Create something new',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Title
                    TextFormField(
                      controller: titleController,
                      validator: Validation.validateRequired,
                      decoration: inputDecoration(
                        hint: 'Enter note title',
                        icon: Icons.title,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Description
                    TextFormField(
                      controller: descriptionController,
                      maxLines: 4,
                      validator: Validation.validateRequired,
                      decoration: inputDecoration(
                        hint: 'Write your thoughts here...',
                        icon: Icons.edit_note,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Add Image
                    InkWell(
                      onTap: () async {
                        final image = await pickImage();

                        if (image != null) {
                          setState(() {
                            imagepath = image;
                          });
                        }
                      },
                      borderRadius: BorderRadius.circular(15),
                      child: Container(
                        width: double.infinity,
                        height: 130,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: imagepath != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.file(
                                  imagepath!,
                                  width: double.infinity,
                                  height: 130,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_photo_alternate_outlined,
                                    size: 35,
                                    color: AppColors.primary,
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    'Choose an image (Optional)',
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    InkWell(
                      onTap: () async {
                        final selectedDate = await selectDate(context);

                        if (selectedDate != null) {
                          setState(() {
                            dateTime = selectedDate;
                          });
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_month),
                            const SizedBox(width: 10),
                            Text(
                              dateTime == null
                                  ? 'Select Date'
                                  : '${dateTime!.day}/${dateTime!.month}/${dateTime!.year}   ${dateTime!.hour}:${dateTime!.minute}',
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 35),

                    // Save Button
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: state is noteLoading
                            ? null
                            : () {
                                if (addnotekey.currentState!.validate()) {
                                  context.read<noteCubit>().addNote(
                                    title: titleController.text.trim(),
                                    content: descriptionController.text.trim(),
                                    image: imagepath?.path.trim(),
                                    datetime:dateTime
                                  );
                                }
                                print(dateTime);
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: state is noteLoading
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Save Note',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
