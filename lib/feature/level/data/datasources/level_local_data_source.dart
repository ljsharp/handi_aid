import 'package:handi_ai/feature/level/data/models/level_model.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

abstract class LevelLocalDataSource {
  Future<List<LevelModel>> getLevels();
  Future<void> saveSelectedLevel(LevelModel level);
  Future<LevelModel?> getSelectedLevel();
}

@LazySingleton(as: LevelLocalDataSource)
class LevelLocalDataSourceImpl implements LevelLocalDataSource {
  @override
  Future<List<LevelModel>> getLevels() async {
    return [
      LevelModel(id: 'kg', name: 'KG'),
      LevelModel(id: 'lp', name: 'Lower Primary'),
      LevelModel(id: 'up', name: 'Upper Primary'),
      LevelModel(id: 'jhs', name: 'JHS'),
      LevelModel(id: 'shs', name: 'SHS'),
    ];
  }

  @override
  Future<void> saveSelectedLevel(LevelModel level) async {
    final box = await Hive.openBox<LevelModel>('selected_level_box');
    await box.put('selected_level', level);
  }

  @override
  Future<LevelModel?> getSelectedLevel() async {
    final box = await Hive.openBox<LevelModel>('selected_level_box');
    return box.get('selected_level');
  }
}
