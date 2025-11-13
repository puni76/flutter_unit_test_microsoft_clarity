// lib/blocs/auth_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:clarity_flutter/clarity_flutter.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../repositories/auth_repository.dart';

// EVENTS
abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AppStarted extends AuthEvent {}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;
  LoginRequested(this.email, this.password);
  @override
  List<Object?> get props => [email, password];
}

class RegisterRequested extends AuthEvent {
  final String email;
  final String password;
  RegisterRequested(this.email, this.password);
  @override
  List<Object?> get props => [email, password];
}

class LogoutRequested extends AuthEvent {}

// STATES
abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class Initial extends AuthState {}

class Loading extends AuthState {}

class Authenticated extends AuthState {
  final User user;
  Authenticated(this.user);
  @override
  List<Object?> get props => [user.uid];
}

class Unauthenticated extends AuthState {}

class AuthFailure extends AuthState {
  final String message;
  AuthFailure(this.message);
  @override
  List<Object?> get props => [message];
}

// BLOC
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  AuthBloc({required this.authRepository}) : super(Initial()) {
    on<AppStarted>((event, emit) {
      final user = authRepository.currentUser;
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(Unauthenticated());
      }
    });

    on<LoginRequested>((event, emit) async {
      emit(Loading());
      try {
        final user = await authRepository.signInWithEmail(
          event.email,
          event.password,
        );
        if (user != null) {
          Clarity.setCustomUserId(user.uid);
          emit(Authenticated(user));
        } else {
          emit(AuthFailure('No user returned'));
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    on<RegisterRequested>((event, emit) async {
      emit(Loading());
      try {
        final user = await authRepository.registerWithEmail(
          event.email,
          event.password,
        );
        if (user != null) {
          Clarity.setCustomUserId(user.uid);
          emit(Authenticated(user));
        } else {
          emit(AuthFailure('Registration failed'));
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    on<LogoutRequested>((event, emit) async {
      await authRepository.signOut();
      Clarity.setCustomUserId("signed_out_user");
      emit(Unauthenticated());
    });
  }
}
