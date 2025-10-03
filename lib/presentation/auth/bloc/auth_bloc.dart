import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthEvent {}

class CheckAuthStatus extends AuthEvent {}

class UpdateLoginEmail extends AuthEvent {
  final String email;
  UpdateLoginEmail(this.email);
}

class UpdateLoginPassword extends AuthEvent {
  final String password;
  UpdateLoginPassword(this.password);
}

class UpdateRegisterEmail extends AuthEvent {
  final String email;
  UpdateRegisterEmail(this.email);
}

class UpdateRegisterPassword extends AuthEvent {
  final String password;
  UpdateRegisterPassword(this.password);
}

class SubmitLogin extends AuthEvent {}

class SubmitRegister extends AuthEvent {}

class LogoutRequested extends AuthEvent {}

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class Authenticated extends AuthState {
  final User user;
  Authenticated(this.user);
}

class Unauthenticated extends AuthState {
  final String? error;
  Unauthenticated({this.error});
}

class AuthFormState extends AuthState {
  final String email;
  final String password;
  final bool isLogin;
  final String? error;

  AuthFormState({
    this.email = '',
    this.password = '',
    this.isLogin = true,
    this.error,
  });

  AuthFormState copyWith({
    String? email,
    String? password,
    bool? isLogin,
    String? error,
  }) {
    return AuthFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLogin: isLogin ?? this.isLogin,
      error: error,
    );
  }
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  AuthBloc() : super(AuthFormState()) {
    on<CheckAuthStatus>((event, emit) {
      final user = _firebaseAuth.currentUser;
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(Unauthenticated());
      }
    });

    on<UpdateLoginEmail>((event, emit) {
      final current = state is AuthFormState
          ? state as AuthFormState
          : AuthFormState();
      emit(current.copyWith(email: event.email, isLogin: true));
    });

    on<UpdateLoginPassword>((event, emit) {
      final current = state is AuthFormState
          ? state as AuthFormState
          : AuthFormState();
      emit(current.copyWith(password: event.password, isLogin: true));
    });

    on<UpdateRegisterEmail>((event, emit) {
      final current = state is AuthFormState
          ? state as AuthFormState
          : AuthFormState();
      emit(current.copyWith(email: event.email, isLogin: false));
    });

    on<UpdateRegisterPassword>((event, emit) {
      final current = state is AuthFormState
          ? state as AuthFormState
          : AuthFormState();
      emit(current.copyWith(password: event.password, isLogin: false));
    });

    on<SubmitLogin>((event, emit) async {
      final current = state as AuthFormState;
      emit(AuthLoading());
      try {
        final userCred = await _firebaseAuth.signInWithEmailAndPassword(
          email: current.email,
          password: current.password,
        );
        emit(Authenticated(userCred.user!));
      } on FirebaseAuthException catch (e) {
        emit(Unauthenticated(error: e.message));
      } catch (_) {
        emit(Unauthenticated(error: "Login failed"));
      }
    });

    on<SubmitRegister>((event, emit) async {
      final current = state as AuthFormState;
      emit(AuthLoading());
      try {
        final userCred = await _firebaseAuth.createUserWithEmailAndPassword(
          email: current.email,
          password: current.password,
        );
        emit(Authenticated(userCred.user!));
      } on FirebaseAuthException catch (e) {
        emit(Unauthenticated(error: e.message));
      } catch (_) {
        emit(Unauthenticated(error: "Registration failed"));
      }
    });

    on<LogoutRequested>((event, emit) async {
      await _firebaseAuth.signOut();
      emit(Unauthenticated());
    });
  }
}
