import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_newsapp/feature/auth/forgrtpassword/screen.dart';
import 'package:note_newsapp/feature/auth/login/cubit/login_cubit.dart';
import 'package:note_newsapp/feature/auth/login/repository/loginrepos.dart';
import 'package:note_newsapp/feature/auth/login/screen.dart';
import 'package:note_newsapp/feature/auth/register/cubit/register_cubit.dart';
import 'package:note_newsapp/feature/auth/register/repository/repos.dart';
import 'package:note_newsapp/feature/auth/register/screen/screen.dart';
import 'package:note_newsapp/feature/home/screen/screeen.dart';
import 'package:note_newsapp/feature/newspage/screen/screen.dart';
import 'package:note_newsapp/feature/note/cubit/addnote_cubit.dart';
import 'package:note_newsapp/feature/note/repository/reposnote.dart';
import 'package:note_newsapp/feature/note/screen/screen.dart';
import 'package:note_newsapp/feature/onboarding/screen.dart';
import 'package:note_newsapp/feature/profile/screen/screen.dart';
import 'package:firebase_core/firebase_core.dart';

final uid = FirebaseAuth.instance.currentUser?.uid;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  print(uid);
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => RegisterCubit(RegisterRepository())),
        BlocProvider(create: (context) => LoginCubit(LoginRepository())),
        BlocProvider(create: (context) => noteCubit(NoteRepository())),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        'onboard': (context) => Onboardscreen(),
        'login': (context) => LoginScreen(),
        'forgotpassword': (context) => ForgotPasswordScreen(),
        'register': (context) => RegisterScreen(),
        'home': (context) => HomeScreen(),
        'profile': (context) => Profile(),
        'news': (context) => NewsPage(),
        'note': (context) => NotePage(),
      },
      home: uid != null ? HomeScreen() : Onboardscreen(),
    );
  }
}
