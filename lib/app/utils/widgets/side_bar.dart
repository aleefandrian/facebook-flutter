import 'package:facebook/app/routes/app_pages.dart';
import 'package:facebook/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: double.infinity,
      color: AppColors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── PROFIL USER ──
            _buildProfileItem(
              name: "Aleef Andrian Susanto",
              onTap: () => Get.toNamed(Routes.HOME),
            ),

            // ── MENU UTAMA ──
            _buildMenuItem(
              title: "Meta AI",
              icon: LucideIcons.sparkles,
              iconColor: const Color(0xFF7B4DFF),
              onTap: () {},
            ),
            _buildMenuItem(
              title: "Teman",
              icon: LucideIcons.users,
              iconColor: const Color(0xFF1877F2),
              onTap: () {},
            ),
            _buildMenuItem(
              title: "Kenangan",
              icon: LucideIcons.history,
              iconColor: const Color(0xFF1DA1F2),
              onTap: () {},
            ),
            _buildMenuItem(
              title: "Tersimpan",
              icon: LucideIcons.bookmark,
              iconColor: const Color(0xFFA033FF),
              onTap: () {},
            ),
            _buildMenuItem(
              title: "Grup",
              icon: LucideIcons.usersRound,
              iconColor: const Color(0xFF1877F2),
              onTap: () {},
            ),
            _buildMenuItem(
              title: "Reels",
              icon: LucideIcons.clapperboard,
              iconColor: const Color(0xFFF35369),
              onTap: () {},
            ),
            _buildMenuItem(
              title: "Marketplace",
              icon: LucideIcons.store,
              iconColor: const Color(0xFF1877F2),
              onTap: () {},
            ),
            _buildMenuItem(
              title: "Kabar",
              icon: LucideIcons.newspaper,
              iconColor: const Color(0xFF1877F2),
              onTap: () {},
            ),

            // ── LIHAT SELENGKAPNYA ──
            _buildSeeMoreItem(onTap: () {}),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Divider(color: AppColors.border, thickness: 1),
            ),

            // ── PINTASAN ANDA ──
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(
                "Pintasan Anda",
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            _buildShortcutItem(
              title: "8 Ball Pool",
              icon: LucideIcons.gamepad2,
              bgColor: const Color(0xFF2D3436),
              onTap: () {},
            ),
            _buildShortcutItem(
              title: "Begu Gaming",
              icon: LucideIcons.swords,
              bgColor: const Color(0xFF636E72),
              onTap: () {},
            ),

            const SizedBox(height: 16),

            // ── FOOTER ──
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(
                "Privasi · Ketentuan · Iklan · Pilihan Iklan · Cookie · Lainnya",
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem({
    required String name,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      hoverColor: Colors.black.withValues(alpha: 0.05),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary,
              ),
              child: const Icon(
                LucideIcons.user,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                name,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required String title,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      hoverColor: Colors.black.withValues(alpha: 0.05),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          children: [
            SizedBox(
              width: 32,
              height: 32,
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeeMoreItem({required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      hoverColor: Colors.black.withValues(alpha: 0.05),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withValues(alpha: 0.08),
              ),
              child: const Icon(
                LucideIcons.chevronDown,
                color: Colors.black,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Lihat selengkapnya",
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShortcutItem({
    required String title,
    required IconData icon,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      hoverColor: Colors.black.withValues(alpha: 0.05),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: bgColor,
              ),
              child: Icon(icon, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
