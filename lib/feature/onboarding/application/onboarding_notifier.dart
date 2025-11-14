import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handi_ai/core/config/injectable_config.dart';
import 'package:handi_ai/core/error/failure/failure.dart';
import 'package:handi_ai/feature/onboarding/domain/usecases/get_onboarding_completed.dart';
import 'package:handi_ai/feature/onboarding/domain/usecases/set_onboarding_completed.dart';
import 'package:injectable/injectable.dart';

class OnboardingState {
  final bool loading;
  final bool completed;
  final Failure? failure;
  OnboardingState({this.loading = false, this.completed = false, this.failure});
  OnboardingState copyWith({bool? loading, bool? completed, Failure? failure}) {
    return OnboardingState(
      loading: loading ?? this.loading,
      completed: completed ?? this.completed,
      failure: failure,
    );
  }
}

@injectable
class OnboardingNotifier extends StateNotifier<OnboardingState> {
  final GetOnboardingCompleted _getCompleted;
  final SetOnboardingCompleted _setCompleted;

  OnboardingNotifier(this._getCompleted, this._setCompleted)
    : super(OnboardingState());

  Future<void> load() async {
    state = state.copyWith(loading: true);
    final res = await _getCompleted();
    res.fold(
      (f) => state = state.copyWith(loading: false, failure: f),
      (completed) =>
          state = state.copyWith(loading: false, completed: completed),
    );
  }

  Future<void> markCompleted() async {
    state = state.copyWith(loading: true);
    final res = await _setCompleted(true);
    res.fold(
      (f) => state = state.copyWith(loading: false, failure: f),
      (_) => state = state.copyWith(loading: false, completed: true),
    );
  }
}

final onboardingNotifierProvider =
    StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
      return getIt<OnboardingNotifier>();
    });
