import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handi_ai/core/config/injectable_config.dart';
import 'package:handi_ai/feature/level/domain/entities/level.dart';
import 'package:handi_ai/feature/level/domain/usecases/get_levels.dart';
import 'package:handi_ai/feature/level/domain/usecases/save_selected_level.dart';
import 'package:injectable/injectable.dart';

class LevelState {
  final List<Level> levels;
  final bool loading;
  final Level? selectedLevel;

  LevelState({
    this.levels = const [],
    this.loading = false,
    this.selectedLevel,
  });

  LevelState copyWith({
    List<Level>? levels,
    bool? loading,
    Level? selectedLevel,
  }) => LevelState(
    levels: levels ?? this.levels,
    loading: loading ?? this.loading,
    selectedLevel: selectedLevel ?? this.selectedLevel,
  );
}

@injectable
class LevelNotifier extends StateNotifier<LevelState> {
  final GetLevels getLevels;
  final SaveSelectedLevel saveSelectedLevel;

  LevelNotifier(this.getLevels, this.saveSelectedLevel) : super(LevelState());

  Future<void> loadLevels() async {
    state = state.copyWith(loading: true);
    final result = await getLevels();
    result.fold(
      (err) => state = state.copyWith(loading: false),
      (levels) => state = state.copyWith(levels: levels, loading: false),
    );
  }

  Future<void> selectLevel(Level level) async {
    await saveSelectedLevel(level);
    state = state.copyWith(selectedLevel: level);
  }
}

final levelNotifierProvider = StateNotifierProvider<LevelNotifier, LevelState>((
  ref,
) {
  return getIt<LevelNotifier>();
});
