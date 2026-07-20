import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/auth_services.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  final _authService = AuthServicesImpl();

  Future<void> loginWithEmailAndPassword(String email, String password) async {
    emit(AuthLoading());
    try {
      final result = await _authService.loginWithEmailAndPassword(
          email, password);
      if (result) {
        emit(AuthDone());
      } else {
        emit(AuthError("Login failed"));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> registerWithEmailAndPassword(String email,
      String password) async {
    emit(AuthLoading());
    try {
      final result = await _authService.registerWithEmailAndPassword(
          email, password);
      if (result) {
        emit(AuthDone());
      } else {
        emit(AuthError("Registration failed"));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
  void checkAuth()
  {
    final user = _authService.currentUser();
    if(user!=null)
    {
      emit( const AuthDone());
    }

  }
}
