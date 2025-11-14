import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animations/animations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handi_ai/feature/learn_gsl/application/lesson_notifier.dart';
import 'package:handi_ai/feature/learn_gsl/presentation/lesson_cart.dart';
import 'lesson_detail_page.dart';

@RoutePage()
class LessonListPage extends ConsumerStatefulWidget {
  const LessonListPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LessonListPageState();
}

class _LessonListPageState extends ConsumerState<LessonListPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(lessonNotifierProvider.notifier).loadLessons();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(lessonNotifierProvider);
    final notifier = ref.read(lessonNotifierProvider.notifier);

    final categories = [
      'All',
      ...{for (final l in state.lessons) l.category},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          'Learn GSL',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.black87),
            onPressed: () => notifier.loadLessons(),
          ),
        ],
      ),
      body: Column(
        children: [
          // 🔍 Floating Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search lessons...',
                hintStyle: const TextStyle(color: Colors.black54),
                prefixIcon: const Icon(Icons.search, color: Colors.black54),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: notifier.search,
            ),
          ),

          // 🏷 Category Chips
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected =
                    state.selectedCategory == cat ||
                    (cat == 'All' && state.selectedCategory == null);
                return ChoiceChip(
                  label: Text(
                    cat,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: Colors.blueAccent,
                  backgroundColor: Colors.grey[200],
                  onSelected: (_) =>
                      notifier.filterByCategory(cat == 'All' ? null : cat),
                );
              },
            ),
          ),

          const SizedBox(height: 12),

          // 📚 Lesson Cards
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: state.loading
                  ? const Center(child: CircularProgressIndicator())
                  : state.filteredLessons.isEmpty
                  ? Center(
                      child: Text(
                        'No lessons found',
                        style: GoogleFonts.poppins(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      itemCount: state.filteredLessons.length,
                      itemBuilder: (context, index) {
                        final lesson = state.filteredLessons[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: OpenContainer(
                            closedElevation: 0,
                            closedColor: Colors.transparent,
                            transitionDuration: const Duration(
                              milliseconds: 450,
                            ),
                            openBuilder: (_, __) =>
                                LessonDetailPage(lesson: lesson),
                            closedBuilder: (_, openContainer) =>
                                GestureDetector(
                                  onTap: openContainer,
                                  child: LessonCard(lesson: lesson),
                                ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
