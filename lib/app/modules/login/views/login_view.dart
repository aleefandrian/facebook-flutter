import 'package:facebook/app/routes/app_pages.dart';
import 'package:facebook/app/theme/app_colors.dart';
import 'package:facebook/app/utils/Footer.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.95,
              child: Row(
                children: [
                  if (!context.isPhone)
                    Expanded(
                      flex: 65,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          border: Border.all(
                            color: AppColors.textSecondary,
                            width: 1,
                          ),
                          image: DecorationImage(
                            image: const AssetImage("assets/images/img-bg.jpg"),
                            fit: BoxFit.cover,
                            colorFilter: ColorFilter.mode(
                              Colors.black.withValues(alpha: 0.45),
                              BlendMode.darken,
                            ),
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                "Logged in on your phone?",
                                style: TextStyle(
                                  color: AppColors.textOnPrimary,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Container(
                                width: 200,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Image.asset(
                                  "assets/images/canvas.png",
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                "Scan the QR code with your",
                                style: TextStyle(
                                  color: AppColors.textOnPrimary,
                                  fontSize: 12,
                                ),
                              ),
                              const Text(
                                "phone's camera and enter this code",
                                style: TextStyle(
                                  color: AppColors.textOnPrimary,
                                  fontSize: 12,
                                ),
                              ),
                              const Text(
                                "to log in.",
                                style: TextStyle(
                                  color: AppColors.textOnPrimary,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                "BZL-MGC-LHKY",
                                style: TextStyle(
                                  color: AppColors.textOnPrimary,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  Expanded(
                    flex: 35,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        border: Border.all(
                          color: AppColors.textSecondary,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          if (context.isPhone) ...[
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: SizedBox(
                                width: 48,
                                height: 48,
                                child: Image.asset(
                                  "assets/images/logo.png",
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            const Divider(
                              height: 1,
                              thickness: 1,
                              color: AppColors.divider,
                            ),
                          ],
                          Expanded(
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(32),
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 600,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      if (!context.isPhone) ...[
                                        SizedBox(
                                          width: 48,
                                          height: 48,
                                          child: Image.asset(
                                            "assets/images/logo.png",
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                        const SizedBox(height: 24),
                                      ],
                                      const Text(
                                        "Log in to Facebook",
                                        style: TextStyle(
                                          color: AppColors.textPrimary,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      TextField(
                                        decoration: InputDecoration(
                                          labelText: 'Email or mobile number',
                                          hintStyle: const TextStyle(
                                            color: AppColors.textSecondary,
                                            fontSize: 14,
                                          ),
                                          floatingLabelStyle: const TextStyle(
                                            color: AppColors.textPrimary,
                                          ),
                                          filled: true,
                                          fillColor: AppColors.surface,
                                          contentPadding:
                                              const EdgeInsets.fromLTRB(
                                                16,
                                                20,
                                                16,
                                                12,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            borderSide: const BorderSide(
                                              color: AppColors.border,
                                              width: 1,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            borderSide: const BorderSide(
                                              color: AppColors.primary,
                                              width: 1.5,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      TextField(
                                        obscureText: true,
                                        decoration: InputDecoration(
                                          labelText: 'Password',
                                          hintStyle: const TextStyle(
                                            color: AppColors.textSecondary,
                                            fontSize: 14,
                                          ),
                                          floatingLabelStyle: const TextStyle(
                                            color: AppColors.textPrimary,
                                          ),
                                          filled: true,
                                          fillColor: AppColors.surface,
                                          contentPadding:
                                              const EdgeInsets.fromLTRB(
                                                16,
                                                20,
                                                16,
                                                12,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            borderSide: const BorderSide(
                                              color: AppColors.border,
                                              width: 1,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            borderSide: const BorderSide(
                                              color: AppColors.primary,
                                              width: 1.5,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      ElevatedButton(
                                        onPressed: () {
                                          Get.toNamed(Routes.HOME);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.primary,
                                          foregroundColor:
                                              AppColors.textOnPrimary,
                                          minimumSize: const Size(
                                            double.infinity,
                                            48,
                                          ),
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                        ),
                                        child: const Text("Log In"),
                                      ),
                                      const SizedBox(height: 8),
                                      ElevatedButton(
                                        onPressed: () {
                                          Get.toNamed(Routes.FORGOT_PASSWORD);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.background,
                                          foregroundColor:
                                              AppColors.textPrimary,
                                          minimumSize: const Size(
                                            double.infinity,
                                            48,
                                          ),
                                          elevation: 0,
                                          shadowColor: Colors.transparent,
                                          overlayColor: Colors.transparent,
                                          splashFactory: NoSplash.splashFactory,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                        ),
                                        child: const Text("Forgot password?"),
                                      ),
                                      const SizedBox(height: 48),
                                      ElevatedButton(
                                        onPressed: () {
                                          Get.toNamed(Routes.REGISTER);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.background,
                                          foregroundColor:
                                              AppColors.textPrimary,
                                          minimumSize: const Size(
                                            double.infinity,
                                            48,
                                          ),
                                          elevation: 0,
                                          shadowColor: Colors.transparent,
                                          overlayColor: Colors.transparent,
                                          splashFactory: NoSplash.splashFactory,
                                          side: const BorderSide(
                                            color: AppColors.primary,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                        ),
                                        child: const Text(
                                          "Create new account",
                                          style: TextStyle(
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      Image.asset(
                                        "assets/images/meta.webp",
                                        height: 16,
                                        fit: BoxFit.contain,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Footer(),
          ],
        ),
      ),
    );
  }
}
