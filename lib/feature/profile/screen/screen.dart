import 'package:flutter/material.dart';
import 'package:note_newsapp/core/func/getuser.dart';
import 'package:note_newsapp/core/theme/colors.dart';
import 'package:note_newsapp/feature/profile/func/countnote.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  late Future userFuture;
  late Future<int?> noteCount;

  @override
  void initState() {
    super.initState();
    userFuture = getUserData();
    noteCount = countNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: AppColors.background,
      ),
      body: FutureBuilder(
        future: userFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            print(snapshot.error);
            return const Center(child: Text('Something went wrong'));
          }

          final user = snapshot.data;

          if (user == null) {
            return const Center(child: Text('User not found'));
          }

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 45,
                  backgroundColor: AppColors.secondary,
                  child: Icon(Icons.person, size: 45, color: AppColors.primary),
                ),

                const SizedBox(height: 25),

                profileItem(
                  icon: Icons.person_outline,
                  title: 'Name',
                  value: user.name,
                ),

                const SizedBox(height: 15),

                profileItem(
                  icon: Icons.email_outlined,
                  title: 'Email',
                  value: user.email,
                ),

                const SizedBox(height: 15),

                FutureBuilder<int?>(
                  future: noteCount,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return profileItem(
                        icon: Icons.note_alt_outlined,
                        title: 'Total Notes',
                        value: 'Loading...',
                      );
                    }

                    return profileItem(
                      icon: Icons.note_alt_outlined,
                      title: 'Total Notes',
                      value: snapshot.data?.toString() ?? 'NO Notes',
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget profileItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 25),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
