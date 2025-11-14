import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handi_ai/core/config/app_router.gr.dart';
import 'package:handi_ai/core/utils/haptic.dart';
import 'package:handi_ai/feature/auth/application/auth_notifier.dart';
import 'package:handi_ai/feature/level/application/level_notifier.dart';

@RoutePage()
class LevelSelectorPage extends ConsumerStatefulWidget {
  final String name;
  const LevelSelectorPage({super.key, required this.name});

  @override
  ConsumerState<LevelSelectorPage> createState() => _LevelSelectorPageState();
}

class _LevelSelectorPageState extends ConsumerState<LevelSelectorPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(levelNotifierProvider.notifier).loadLevels();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(levelNotifierProvider);
    final notifier = ref.read(levelNotifierProvider.notifier);

    final colorScheme = Theme.of(context).colorScheme;

    // Icon + color map for levels
    final Map<String, (IconData, Color)> levelStyles = {
      'kg': (Icons.child_care_rounded, Colors.pinkAccent),
      'lp': (Icons.menu_book_rounded, Colors.orangeAccent),
      'up': (Icons.school_rounded, Colors.amber.shade700),
      'jhs': (Icons.science_rounded, Colors.teal),
      'shs': (Icons.workspace_premium_rounded, Colors.indigoAccent),
    };

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F5),
      appBar: AppBar(
        title: const Text(
          "Select Education Level",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
        centerTitle: true,
      ),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : state.levels.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.school_outlined,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "No levels found.",
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: () => notifier.loadLevels(),
                    icon: const Icon(Icons.refresh),
                    label: const Text("Retry"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                    ),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Choose your level of education",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.levels.length,
                      itemBuilder: (context, index) {
                        final level = state.levels[index];
                        final isSelected = state.selectedLevel?.id == level.id;

                        // Get icon & color based on ID
                        final (icon, color) =
                            levelStyles[level.id] ??
                            (Icons.school_outlined, Colors.deepPurpleAccent);

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? color.withOpacity(0.08)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected ? color : Colors.grey.shade300,
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                                color: Colors.black.withOpacity(0.05),
                              ),
                            ],
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 8,
                            ),
                            leading: CircleAvatar(
                              radius: 24,
                              backgroundColor: isSelected
                                  ? color
                                  : color.withOpacity(0.15),
                              child: Icon(
                                icon,
                                color: isSelected ? Colors.white : color,
                                size: 22,
                              ),
                            ),
                            title: Text(
                              level.name,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: isSelected ? color : Colors.black87,
                              ),
                            ),
                            subtitle: Text(
                              _getSubtitle(level.id),
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 13,
                              ),
                            ),
                            trailing: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 250),
                              child: isSelected
                                  ? Icon(Icons.check_circle, color: color)
                                  : const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: Colors.grey,
                                    ),
                            ),
                            onTap: () {
                              notifier.selectLevel(level);
                              ref
                                  .read(authNotifierProvider.notifier)
                                  .login(widget.name, level.name);
                              // HapticUtil.medium();
                              // ScaffoldMessenger.of(context).showSnackBar(
                              //   SnackBar(
                              //     content: Text('Selected: ${level.name}'),
                              //     duration: const Duration(milliseconds: 900),
                              //   ),
                              // );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: state.selectedLevel == null
            ? null
            : () {
                HapticUtil.medium();
                context.router.replace(DashboardRoute());
              },
        label: const Text(
          "Continue",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        icon: const Icon(Icons.arrow_forward_rounded),
        backgroundColor: state.selectedLevel == null
            ? Colors.grey
            : Colors.deepPurpleAccent,
      ),
    );
  }

  String _getSubtitle(String id) {
    switch (id) {
      case 'kg':
        return "Kindergarten learners (ages 4–6)";
      case 'lp':
        return "Lower Primary (Basic 1–3)";
      case 'up':
        return "Upper Primary (Basic 4–6)";
      case 'jhs':
        return "Junior High School (Basic 7–9)";
      case 'shs':
        return "Senior High School";
      default:
        return "Education level";
    }
  }
}
