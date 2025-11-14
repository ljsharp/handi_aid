import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:handi_ai/core/config/app_router.gr.dart';
import 'package:handi_ai/core/utils/haptic.dart';
import 'package:handi_ai/feature/onboarding/application/onboarding_notifier.dart';

@RoutePage()
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  final PageController _pageController = PageController();
  int _index = 0;

  final List<_OnboardSlide> slides = [
    _OnboardSlide(
      title: 'Welcome to Handi-AI',
      subtitle:
          'AI-powered, offline-first sign language learning for inclusive classrooms.',
      image: 'https://cdn-icons-png.flaticon.com/512/5903/5903335.png',
      bgGradient: [Color(0xFFEEF2FF), Color(0xFFE0E7FF)],
    ),
    _OnboardSlide(
      title: 'Learn Progressively',
      subtitle:
          'Follow the GES curriculum from KG to SHS — at your own pace, anytime.',
      image: 'https://cdn-icons-png.flaticon.com/512/9957/9957153.png',
      bgGradient: [Color(0xFFFFF7E5), Color(0xFFFFE7A7)],
    ),
    _OnboardSlide(
      title: 'Contribute Signs',
      subtitle:
          'Help grow the Ghanaian Sign Language library — record and share new signs easily.',
      image: 'https://cdn-icons-png.flaticon.com/512/8104/8104273.png',
      bgGradient: [Color(0xFFE9FFF8), Color(0xFFD0FBE6)],
    ),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(onboardingNotifierProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final onboardingState = ref.watch(onboardingNotifierProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Fullscreen PageView
          PageView.builder(
            controller: _pageController,
            itemCount: slides.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (_, i) {
              final s = slides[i];
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: s.bgGradient,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Illustration
                        Expanded(
                          flex: 3,
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 20.h),
                            child: Image.network(
                              s.image,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.image_not_supported_outlined,
                                size: 100,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        // Text content
                        Expanded(
                          flex: 2,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                s.title,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.headlineSmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: Colors.black87,
                                    ),
                              ),
                              SizedBox(height: 12.h),
                              Text(
                                s.subtitle,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(color: Colors.black54),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 100.h),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

          Positioned(
            bottom: 40.h,
            left: 20.w,
            right: 20.w,
            child: Column(
              children: [
                // Page indicators
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    slides.length,
                    (j) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.all(4),
                      width: _index == j ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _index == j
                            ? Colors.deepPurpleAccent
                            : Colors.deepPurpleAccent.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                // Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: Colors.deepPurpleAccent,
                            width: 1.5,
                          ),
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          backgroundColor: Colors.white.withOpacity(0.2),
                        ),
                        onPressed: _index == slides.length - 1
                            ? null
                            : () {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 400),
                                  curve: Curves.easeInOutCubic,
                                );
                                HapticUtil.light();
                              },
                        child: Text(
                          _index == slides.length - 1 ? 'Done' : 'Next',
                          style: const TextStyle(
                            color: Colors.deepPurpleAccent,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurpleAccent,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: onboardingState.loading
                            ? null
                            : () async {
                                await ref
                                    .read(onboardingNotifierProvider.notifier)
                                    .markCompleted();
                                HapticUtil.medium();
                                if (context.mounted) {
                                  context.router.replace(const LoginPage());
                                }
                              },
                        child: onboardingState.loading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                'Get Started',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardSlide {
  final String title;
  final String subtitle;
  final String image;
  final List<Color> bgGradient;
  _OnboardSlide({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.bgGradient,
  });
}
