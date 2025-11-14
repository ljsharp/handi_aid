import 'package:dartz/dartz.dart';
import 'package:handi_ai/core/error/failure/failure.dart';
import 'package:handi_ai/feature/auth/domain/entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login(String name, String level);
  Future<Either<Failure, User?>> getLoggedInUser();
  Future<Either<Failure, Unit>> logout();
}
