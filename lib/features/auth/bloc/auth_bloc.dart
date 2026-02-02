import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Events
abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;
  LoginEvent(this.email, this.password);
  @override
  List<Object?> get props => [email, password];
}

class SelectRoleEvent extends AuthEvent {
  final String role;
  SelectRoleEvent(this.role);
  @override
  List<Object?> get props => [role];
}

class LogoutEvent extends AuthEvent {}

// State
enum AuthStatus { initial, loading, authenticated, unauthenticated, roleSelected }

class AuthState extends Equatable {
  final AuthStatus status;
  final String? role;
  final String? error;

  const AuthState({
    this.status = AuthStatus.initial,
    this.role,
    this.error,
  });

  AuthState copyWith({
    AuthStatus? status,
    String? role,
    String? error,
  }) {
    return AuthState(
      status: status ?? this.status,
      role: role ?? this.role,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, role, error];
}

// BLoC
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthState()) {
    on<LoginEvent>(_onLogin);
    on<SelectRoleEvent>(_onSelectRole);
    on<LogoutEvent>(_onLogout);
  }

  void _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    emit(state.copyWith(status: AuthStatus.authenticated));
  }

  void _onSelectRole(SelectRoleEvent event, Emitter<AuthState> emit) {
    emit(state.copyWith(status: AuthStatus.roleSelected, role: event.role));
  }

  void _onLogout(LogoutEvent event, Emitter<AuthState> emit) {
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }
}
