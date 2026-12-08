import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:note_newsapp/feature/auth/model/usermodel.dart';

class RegisterRepository {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    // Create Firebase Auth Account
    final credential = await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    // Update Display Name
    await credential.user!.updateDisplayName(name.trim());

    // Create User Model
    final userModel = UserModel(
      uid: credential.user!.uid,
      name: name.trim(),
      email: email.trim(),
    );

    // Save User in Firestore
    try {
      await firestore
          .collection('users')
          .doc(userModel.uid)
          .set(userModel.toJson());
      print('Firestore Save Success');
    } on FirebaseException catch (e) {
      print('Firestore Error Code: ${e.code}');
      print('Firestore Error Message: ${e.message}');
      rethrow;
    }
  }
}
