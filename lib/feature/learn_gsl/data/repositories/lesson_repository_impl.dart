import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/lesson_entity.dart';
import '../../domain/repositories/lesson_repository.dart';
import '../datasources/lesson_local_data_source.dart';
import '../../../../core/error/failure/failure.dart';
import '../models/lesson_model.dart';

@LazySingleton(as: LessonRepository)
class LessonRepositoryImpl implements LessonRepository {
  final LessonLocalDataSource localDataSource;

  LessonRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<LessonEntity>>> getLessons() async {
    try {
      final models = await localDataSource.getLessons();
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(Failure('Failed to load lessons: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> addLesson(LessonEntity lesson) async {
    try {
      final model = LessonModel.fromEntity(lesson);
      await localDataSource.addLesson(model);
      return const Right(unit);
    } catch (e) {
      return Left(Failure('Failed to save lesson: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveLessons(List<LessonEntity> lessons) async {
    try {
      for (var lesson in lessons) {
        final model = LessonModel.fromEntity(lesson);
        await localDataSource.addLesson(model);
      }
      return const Right(unit);
    } catch (e) {
      return Left(Failure('Failed to save lessons: $e'));
    }
  }
}
