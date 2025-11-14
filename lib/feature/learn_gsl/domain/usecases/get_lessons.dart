import 'package:dartz/dartz.dart';
import '../repositories/lesson_repository.dart';
import '../entities/lesson_entity.dart';
import '../../../../core/error/failure/failure.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetLessons {
  final LessonRepository repository;

  GetLessons(this.repository);

  Future<Either<Failure, List<LessonEntity>>> call() async {
    return await repository.getLessons();
  }
}
