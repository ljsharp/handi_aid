import 'package:dartz/dartz.dart';
import 'package:handi_ai/core/error/failure/failure.dart';
import 'package:handi_ai/feature/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOnboardingCompleted {
  final OnboardingRepository repository;
  GetOnboardingCompleted(this.repository);
  Future<Either<Failure, bool>> call() {
    return repository.isCompleted();
  }
}
