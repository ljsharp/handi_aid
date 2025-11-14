import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handi_ai/core/config/injectable_config.dart';
import 'package:handi_ai/core/error/failure/failure.dart';
import 'package:handi_ai/feature/auth/domain/entities/user.dart';
import 'package:handi_ai/feature/auth/domain/usecases/get_logged_in_user.dart';
import 'package:handi_ai/feature/auth/domain/usecases/login_user.dart';
import 'package:handi_ai/feature/auth/domain/usecases/logout_user.dart';
import 'package:injectable/injectable.dart';

class AuthState {
  final bool loading;
  final User? user;
  final Failure? failure;

  AuthState({this.loading = false, this.user, this.failure});

  AuthState copyWith({bool? loading, User? user, Failure? failure}) {
    return AuthState(
      loading: loading ?? this.loading,
      user: user ?? this.user,
      failure: failure ?? this.failure,
    );
  }
}

@injectable
class AuthNotifier extends StateNotifier<AuthState> {
  final LoginUser loginUser;
  final GetLoggedInUser getLoggedInUser;
  final LogoutUser logoutUser;

  AuthNotifier(this.loginUser, this.getLoggedInUser, this.logoutUser)
    : super(AuthState());

  Future<void> login(String name, String level) async {
    state = state.copyWith(loading: true);
    final result = await loginUser(name, level);
    state = result.fold(
      (f) => state.copyWith(loading: false, failure: f),
      (u) => state.copyWith(loading: false, user: u),
    );
  }

  Future<void> loadUser() async {
    final result = await getLoggedInUser();
    state = result.fold(
      (f) => state.copyWith(failure: f),
      (u) => state.copyWith(user: u),
    );
  }

  Future<void> logout() async {
    await logoutUser();
    state = AuthState();
  }
}

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => getIt<AuthNotifier>(),
);
