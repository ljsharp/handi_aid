import 'package:dartz/dartz.dart';
import '../entities/lesson_entity.dart';
import '../../../../core/error/failure/failure.dart';

abstract class LessonRepository {
  Future<Either<Failure, List<LessonEntity>>> getLessons();
  Future<Either<Failure, Unit>> addLesson(LessonEntity lesson);
  Future<Either<Failure, Unit>> saveLessons(List<LessonEntity> lessons);
}
