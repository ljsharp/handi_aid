import 'package:dartz/dartz.dart';
import 'package:handi_ai/core/error/failure/failure.dart';

abstract class OnboardingRepository {
  Future<Either<Failure, void>> setCompleted(bool value);
  Future<Either<Failure, bool>> isCompleted();
}
