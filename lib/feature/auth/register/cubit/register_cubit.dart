import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:note_newsapp/core/handelerror/handelerror.dart';
import 'package:note_newsapp/feature/auth/register/repository/repos.dart';
part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this.repository) : super(RegisterInitial());

  final RegisterRepository repository;

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(RegisterLoading());

    try {
      await repository.register(name: name, email: email, password: password);
      emit(RegisterSuccess(message: 'Registration successful'));
    } on FirebaseAuthException catch (e) {
      emit(RegisterFailure(error: HandleError.handleAuthError(e)));
    } catch (e) {
      emit(RegisterFailure(error: 'Something went wrong. Please try again'));
    }
  }
}
