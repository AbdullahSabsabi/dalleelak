import 'package:daleelak/features/auth/data/supabase_auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daleelak/features/auth/presentation/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;

  AuthCubit(this._repository) : super(const AuthInitial()) {
    _checkCurrentUser();
  }

  Future<void> _checkCurrentUser() async {
    try {
      final profile = await _repository.getCurrentUserProfile();

      if (profile == null) {
        emit(const AuthUnauthenticated());
      } else {
        emit(AuthAuthenticated(profile));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
  }) async {
    emit(const AuthLoading());

    try {
      final profile = await _repository.signUp(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );

      if (profile == null) {
        emit(const AuthUnauthenticated());
      } else {
        emit(AuthAuthenticated(profile));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    emit(const AuthLoading());

    try {
      final profile = await _repository.signIn(
        email: email,
        password: password,
      );

      if (profile == null) {
        emit(const AuthUnauthenticated());
      } else {
        emit(AuthAuthenticated(profile));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> signOut() async {
    emit(const AuthLoading());

    try {
      await _repository.signOut();
      emit(const AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> signInWithGoogle({String? serverId, String? androidId}) async {
    emit(const AuthLoading());

    try {
      final profile = await _repository.signInWithGoogle(
        serverId: serverId,
        androidId: androidId,
      );

      if (profile == null) {
        emit(const AuthUnauthenticated());
      } else {
        emit(AuthAuthenticated(profile));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
