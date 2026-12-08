import 'package:firebase_auth/firebase_auth.dart';
import 'package:note_newsapp/core/func/getuser.dart';

Future<int?> countNotes() async {
  final uid = FirebaseAuth.instance.currentUser?.uid;

  if (uid == null) return null;

  try {
    final result = await firestore
        .collection('users')
        .doc(uid)
        .collection('notes')
        .count()
        .get();

    return result.count;
  } catch (e) {
    print('Error counting notes: $e');
    return null;
  }
}
