import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:note_newsapp/feature/note/model/notemodel.dart';

class NoteRepository {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<void> addNote({
    required String title,
    required String content,
    required String? image,
    required DateTime? datetime,
  }) async {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    final noteRef = firestore
        .collection('users')
        .doc(user.uid)
        .collection('notes')
        .doc();

    final note = NoteModel(
      id: noteRef.id,
      title: title.trim(),
      content: content.trim(),
      image: image ?? '',
      createdAt: datetime!,
      userId: user.uid,
    );

    await noteRef.set(note.toJson());
  }

  Future<List<NoteModel>> fetchNotes() async {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    final querySnapshot = await firestore
        .collection('users')
        .doc(user.uid)
        .collection('notes')
        .orderBy('createdAt', descending: true)
        .get();

    return querySnapshot.docs.map((doc) {
      return NoteModel.fromJson({...doc.data(), 'id': doc.id});
    }).toList();
  }

  Future<void> deleteNote(String noteId) async {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    await firestore
        .collection('users')
        .doc(user.uid)
        .collection('notes')
        .doc(noteId)
        .delete();
  }
}
