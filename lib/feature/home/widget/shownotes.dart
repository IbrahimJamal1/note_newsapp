import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_newsapp/core/theme/colors.dart';
import 'package:note_newsapp/feature/note/cubit/addnote_cubit.dart';
import 'package:note_newsapp/feature/home/widget/designcard.dart';
import 'package:note_newsapp/feature/note/widget/deletenote.dart';

class Shownotes extends StatelessWidget {
  const Shownotes({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<noteCubit, noteState>(
      builder: (context, state) {
        if (state is noteLoading) {
          return const Align(
            alignment: Alignment.center,
            child: CircularProgressIndicator(),
          );
        }

        if (state is noteFailure) {
          return Center(
            child: Text(
              state.error,
              style: const TextStyle(color: AppColors.error),
            ),
          );
        }

        if (state is noteSuccess) {
          if (state.notes.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.note_alt_outlined,
                        size: 55,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'No notes yet!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Your notes will appear here.\nStart writing your first note!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),

                    SizedBox(height: 30),

                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, 'note');
                      },
                      icon: const Icon(Icons.add, size: 20),
                      label: const Text(
                        'Add Note',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.notes.length,
            itemBuilder: (context, index) {
              final note = state.notes[index];

              return InkWell(
                onLongPress: () {
                  showDeleteDialog(
                    context,
                    onDelete: () {
                      context.read<noteCubit>().deleteNote(note.id);
                    },
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: noteCard(
                    title: note.title,
                    description: note.content,
                    date: note.createdAt,
                    image: note.image.isEmpty ? null : note.image,
                  ),
                ),
              );
            },
          );
        }

        return const SizedBox();
      },
    );
  }
}
