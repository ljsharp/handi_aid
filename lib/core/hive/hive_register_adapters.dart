import 'package:handi_ai/feature/auth/data/models/user_model.dart';
import 'package:handi_ai/feature/learn_gsl/data/datasources/lesson_seeder.dart';
import 'package:handi_ai/feature/learn_gsl/data/models/lesson_model.dart';
import 'package:handi_ai/feature/level/data/models/level_model.dart';
import 'package:hive/hive.dart';

class HiveRegisterAdapters {
  static Future<void> registerAdapters() async {
    Hive.registerAdapter(UserModelAdapter());
    await Hive.openBox<UserModel>('userBox');

    Hive.registerAdapter(LevelModelAdapter());
    await Hive.openBox<LevelModel>('levelBox');

    Hive.registerAdapter(LessonModelAdapter());
    await Hive.openBox<LessonModel>('lessonBox');
  }
}
