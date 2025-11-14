import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handi_ai/core/config/injectable_config.dart';
import 'package:handi_ai/feature/learn_gsl/domain/entities/lesson_entity.dart';
import 'package:handi_ai/feature/learn_gsl/domain/usecases/get_lessons.dart';
import 'package:handi_ai/feature/learn_gsl/domain/usecases/save_lessons.dart';
import 'package:injectable/injectable.dart';

class LessonState {
  final List<LessonEntity> lessons;
  final List<LessonEntity> filteredLessons;
  final bool loading;
  final String searchQuery;
  final String? selectedCategory;

  LessonState({
    this.lessons = const [],
    this.filteredLessons = const [],
    this.loading = false,
    this.searchQuery = '',
    this.selectedCategory,
  });

  LessonState copyWith({
    List<LessonEntity>? lessons,
    List<LessonEntity>? filteredLessons,
    bool? loading,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return LessonState(
      lessons: lessons ?? this.lessons,
      filteredLessons: filteredLessons ?? this.filteredLessons,
      loading: loading ?? this.loading,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

@injectable
class LessonNotifier extends StateNotifier<LessonState> {
  final GetLessons _getLessons;
  final SaveLessons _saveLessons;

  LessonNotifier(this._getLessons, this._saveLessons) : super(LessonState());

  Future<void> loadLessons() async {
    state = state.copyWith(loading: true);
    final result = await _getLessons();
    result.fold(
      (failure) => state = state.copyWith(loading: false),
      (lessons) => state = LessonState(lessons: lessons, loading: false),
    );
  }

  Future<void> saveLessons(List<LessonEntity> lessons) async {
    await _saveLessons(lessons);
    await loadLessons();
  }

  Future<void> clearLessons() async {
    await _saveLessons([]);
    await loadLessons();
  }

  void search(String query) {
    final filtered = state.lessons.where((lesson) {
      final matchesTitle = lesson.title.toLowerCase().contains(
        query.toLowerCase(),
      );
      final matchesCategory =
          state.selectedCategory == null ||
          lesson.category == state.selectedCategory;
      return matchesTitle && matchesCategory;
    }).toList();

    state = state.copyWith(filteredLessons: filtered, searchQuery: query);
  }

  void filterByCategory(String? category) {
    final filtered = state.lessons.where((lesson) {
      final matchesCategory = category == null || lesson.category == category;
      final matchesSearch = lesson.title.toLowerCase().contains(
        state.searchQuery.toLowerCase(),
      );
      return matchesCategory && matchesSearch;
    }).toList();

    state = state.copyWith(
      filteredLessons: filtered,
      selectedCategory: category,
    );
  }
}

final lessonNotifierProvider =
    StateNotifierProvider<LessonNotifier, LessonState>(
      (ref) => getIt<LessonNotifier>(),
    );
