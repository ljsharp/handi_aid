import 'package:handi_ai/feature/learn_gsl/data/datasources/lesson_seeder.dart';
import 'package:hive/hive.dart';
import '../models/lesson_model.dart';
import 'package:injectable/injectable.dart';

abstract class LessonLocalDataSource {
  Future<List<LessonModel>> getLessons();
  Future<void> addLesson(LessonModel lesson);
  Future<void> saveLessons(List<LessonModel> lessons);
  Future<void> clearLessons();
}

@LazySingleton(as: LessonLocalDataSource)
class LessonLocalDataSourceImpl implements LessonLocalDataSource {
  static const String boxName = 'lessonsBox';

  @override
  Future<List<LessonModel>> getLessons() async {
    final box = await Hive.openBox<LessonModel>(boxName);
    await LessonSeeder.seedIfEmpty(box);
    return box.values.toList();
  }

  @override
  Future<void> addLesson(LessonModel lesson) async {
    final box = await Hive.openBox<LessonModel>(boxName);
    await box.put(lesson.id, lesson);
  }

  @override
  Future<void> clearLessons() async {
    final box = await Hive.openBox<LessonModel>(boxName);
    await box.clear();
  }

  @override
  Future<void> saveLessons(List<LessonModel> lessons) async {
    final box = await Hive.openBox<LessonModel>(boxName);
    for (var lesson in lessons) {
      await box.put(lesson.id, lesson);
    }
  }
}
