import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<CheckAuthStatus>((event, emit) async {
      emit(AuthLoading());
      await Future.delayed(const Duration(seconds: 2)); // simulate splash delay
      var box = Hive.box('authBox');
      bool isLoggedIn = box.get('isLoggedIn', defaultValue: false);
      if (isLoggedIn) {
        emit(AuthAuthenticated());
      } else {
        emit(AuthUnauthenticated());
      }
    });

    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());
      await Future.delayed(const Duration(seconds: 1)); // simulate API call
      
      // Basic validation logic
      if (event.email.isNotEmpty && event.email.contains('@') && event.password.length >= 6) {
        var box = Hive.box('authBox');
        await box.put('isLoggedIn', true);
        emit(AuthAuthenticated());
      } else {
        emit(const AuthError('Invalid email or password (min 6 chars).'));
      }
    });
  }
}
