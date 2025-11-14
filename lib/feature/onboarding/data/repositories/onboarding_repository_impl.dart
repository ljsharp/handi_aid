import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:handi_ai/feature/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'package:handi_ai/feature/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:handi_ai/core/error/failure/failure.dart';

@LazySingleton(as: OnboardingRepository)
class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource local;

  OnboardingRepositoryImpl(this.local);

  @override
  Future<Either<Failure, void>> setCompleted(bool value) async {
    try {
      await local.setCompleted(value);
      return Right(null);
    } catch (e) {
      return Left(Failure('Unable to save onboarding flag: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> isCompleted() async {
    try {
      final result = await local.isCompleted();
      return Right(result);
    } catch (e) {
      return Left(Failure('Unable to read onboarding flag: $e'));
    }
  }
}
