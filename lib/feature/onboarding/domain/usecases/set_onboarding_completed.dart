import 'package:dartz/dartz.dart';
import 'package:handi_ai/core/error/failure/failure.dart';
import 'package:handi_ai/feature/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class SetOnboardingCompleted {
  final OnboardingRepository repository;
  SetOnboardingCompleted(this.repository);
  Future<Either<Failure, void>> call(bool value) {
    return repository.setCompleted(value);
  }
}
