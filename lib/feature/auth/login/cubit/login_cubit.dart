import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:note_newsapp/core/handelerror/handelerror.dart';
import 'package:note_newsapp/feature/auth/login/repository/loginrepos.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.repository) : super(LoginInitial());

  final LoginRepository repository;

  Future<void> login({required String email, required String password}) async {
    emit(LoginLoading());

    try {
      await repository.login(email: email, password: password);

      emit(LoginSuccess(message: 'Login successful'));
    } on FirebaseAuthException catch (e) {
      emit(LoginFailure(error: HandleError.handleAuthError(e)));
    } catch (e) {
      emit(LoginFailure(error: 'Something went wrong. Please try again'));
    }
  }

  Future<void> loginWithGoogle() async {
    emit(LoginLoading());

    try {
      await repository.loginWithGoogle();

      emit(LoginSuccess(message: 'Login successful'));
    } on FirebaseAuthException catch (e) {
      emit(LoginFailure(error: HandleError.handleAuthError(e)));
    } catch (e) {
      print('Error during Google login: $e');
      emit(LoginFailure(error: 'Something went wrong. Please try again'));
    }
  }
}
