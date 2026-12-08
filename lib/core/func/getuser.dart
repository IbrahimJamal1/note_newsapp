import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:note_newsapp/feature/auth/model/usermodel.dart';

final FirebaseFirestore firestore = FirebaseFirestore.instance;

Future<UserModel?> getUserData() async {
  final user = FirebaseAuth.instance.currentUser;

  if (user == null) return null;

  final doc = await firestore.collection('users').doc(user.uid).get();

  if (!doc.exists) return null;

  print(user);
  return UserModel.fromJson(doc.data()!);
}
