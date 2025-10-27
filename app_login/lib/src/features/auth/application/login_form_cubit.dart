import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_form_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  void toggleRememberMe(bool newValue) {
    emit(state.copyWith(isRememberMeChecked: newValue));
  }

  Future<void> submit(String email, String password) async {
    emit(state.copyWith(status: LoginStatus.loading, errorMessage: null));
    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulación de red

      const hardcodedEmail = 'bogarthpena@gmail.com';
      const hardcodedPassword = '123456';

      final isValid = email.trim() == hardcodedEmail && password.trim() == hardcodedPassword;

      if (!isValid) {
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            errorMessage: 'Credenciales inválidas',
          ),
        );
        return;
      }

      emit(state.copyWith(status: LoginStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: LoginStatus.failure,
          errorMessage: 'Error inesperado. Intenta de nuevo.',
        ),
      );
    }
  }

  void resetFlow() {
    emit(state.copyWith(status: LoginStatus.initial, errorMessage: null));
  }
}

