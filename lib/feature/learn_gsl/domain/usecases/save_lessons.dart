import 'package:dartz/dartz.dart';
import '../entities/lesson_entity.dart';
import '../repositories/lesson_repository.dart';
import '../../../../core/error/failure/failure.dart';
import 'package:injectable/injectable.dart';

@injectable
class SaveLessons {
  final LessonRepository repository;

  SaveLessons(this.repository);

  Future<Either<Failure, Unit>> call(List<LessonEntity> lessons) {
    return repository.saveLessons(lessons);
  }
}
