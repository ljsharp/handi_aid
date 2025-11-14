import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:handi_ai/core/config/app_router.gr.dart';
import 'package:handi_ai/feature/auth/application/auth_notifier.dart';

@RoutePage()
class InitScreen extends ConsumerStatefulWidget {
  const InitScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _InitScreenState();
}

class _InitScreenState extends ConsumerState<InitScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 5));

      // Step 3: Fetch current user
      await ref.read(authNotifierProvider.notifier).loadUser();
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AuthState>(authNotifierProvider, (_, state) {
      if (state.user != null) {
        log("User is logged in: ${state.user}");
        context.router.replace(const DashboardRoute());
        return;
      }
      log("Navigating to LoginPage");
      context.router.replace(const WelcomeRoute());
    });

    return Scaffold(
      body: Container(
        width: 1.sw,
        height: 1.sh,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/splash.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(100.r),
              child: Image.asset(
                "assets/images/logo.png",
                width: 150.w,
                height: 150.h,
              ),
            ),
            SizedBox(height: 0.5.sh),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
