import 'package:facebook/app/routes/app_pages.dart';
import 'package:facebook/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            SizedBox(
              width: 40,
              height: 40,
              child: Image.asset("assets/images/logo.png", fit: BoxFit.contain),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 240,
              height: 40,
              child: TextField(
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.background,
                  hintText: "Cari di Facebook",
                  hintStyle: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 15,
                  ),
                  prefixIcon: const Icon(
                    LucideIcons.search,
                    color: AppColors.textSecondary,
                    size: 18,
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildNavTab(
                    icon: LucideIcons.home,
                    isActive: true,
                    onTap: () {},
                  ),
                  _buildNavTab(
                    icon: LucideIcons.clapperboard,
                    isActive: false,
                    onTap: () {},
                  ),
                  _buildNavTab(
                    icon: LucideIcons.users,
                    isActive: false,
                    onTap: () {},
                  ),
                  _buildNavTab(
                    icon: LucideIcons.store,
                    isActive: false,
                    onTap: () {},
                  ),
                  _buildNavTab(
                    icon: LucideIcons.circleUser,
                    isActive: false,
                    onTap: () {},
                  ),
                ],
              ),
            ),

            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildCircleIcon(
                  icon: LucideIcons.layoutGrid,
                  onPressed: () {},
                ),
                const SizedBox(width: 8),
                _buildCircleIcon(
                  icon: LucideIcons.messageCircle,
                  onPressed: () {},
                ),
                const SizedBox(width: 8),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    _buildCircleIcon(icon: LucideIcons.bell, onPressed: () {}),
                    Positioned(
                      right: -2,
                      top: -2,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: const Center(
                          child: Text(
                            "3",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    Get.defaultDialog(
                      title: "Sign Out",
                      titleStyle: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                      middleText: "Are you sure you want to sign out?",
                      middleTextStyle: const TextStyle(
                        color: AppColors.textSecondary,
                      ),
                      backgroundColor: AppColors.surface,
                      textCancel: "Cancel",
                      cancelTextColor: AppColors.textSecondary,
                      textConfirm: "Sign Out",
                      confirmTextColor: AppColors.surface,
                      buttonColor: AppColors.danger,
                      onConfirm: () {
                        Get.offAllNamed(Routes.LOGIN);
                      },
                    );
                  },
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                        child: const Icon(
                          LucideIcons.user,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      Positioned(
                        right: -2,
                        bottom: -2,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.surface,
                              width: 1.5,
                            ),
                          ),
                          child: const Icon(
                            LucideIcons.chevronDown,
                            color: Colors.black,
                            size: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavTab({
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 100,
        height: 56,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? AppColors.primary : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Icon(
          icon,
          color: isActive ? AppColors.primary : AppColors.textSecondary,
          size: 24,
        ),
      ),
    );
  }

  Widget _buildCircleIcon({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: AppColors.background,
        fixedSize: const Size(40, 40),
        shape: const CircleBorder(),
      ),
      icon: Icon(icon, color: Colors.black, size: 20),
    );
  }
}
