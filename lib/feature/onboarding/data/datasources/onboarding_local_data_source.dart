import 'package:shared_preferences/shared_preferences.dart';
import 'package:injectable/injectable.dart';

abstract class OnboardingLocalDataSource {
  Future<void> setCompleted(bool value);
  Future<bool> isCompleted();
}

@LazySingleton(as: OnboardingLocalDataSource)
class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  static const _kOnboardingKey = 'onboarding_completed';
  final SharedPreferences prefs;

  OnboardingLocalDataSourceImpl(this.prefs);

  @override
  Future<void> setCompleted(bool value) async {
    await prefs.setBool(_kOnboardingKey, value);
  }

  @override
  Future<bool> isCompleted() async {
    return prefs.getBool(_kOnboardingKey) ?? false;
  }
}
