import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handi_ai/feature/auth/data/models/user_model.dart';
import 'package:handi_ai/feature/level/data/models/level_model.dart';
import 'package:hive/hive.dart';

final hiveServiceProvider = Provider<HiveService>((ref) => HiveService());

class HiveService {
  Future<void> saveLevel(LevelModel level) async {
    final box = await Hive.openBox<LevelModel>('levelBox');
    await box.put('selected_level', level);
  }

  Future<LevelModel?> getLevel() async {
    final box = await Hive.openBox<LevelModel>('levelBox');
    return box.get('selected_level');
  }

  Future<void> saveUser(UserModel user) async {
    final userBox = await Hive.openBox<UserModel>('userBox');
    await userBox.put('logged_in_user', user);
  }

  Future<UserModel?> getUser() async {
    final userBox = await Hive.openBox<UserModel>('userBox');
    return userBox.get('logged_in_user');
  }
}
