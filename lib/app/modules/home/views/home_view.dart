import 'package:facebook/app/theme/app_colors.dart';
import 'package:facebook/app/utils/friend_list.dart';
import 'package:facebook/app/utils/post_card.dart';
import 'package:facebook/app/utils/story.dart';
import 'package:facebook/app/utils/widgets/nav_bar.dart';
import 'package:facebook/app/utils/widgets/side_bar.dart';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  HomeView({super.key});

  final GlobalKey<ScaffoldState> _drawerKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final suggestions = [
      {
        'name': 'Surya Dimas',
        'subtitle': 'Diikuti oleh 2 rb',
        'mutualCount': 0,
      },
      {
        'name': 'Anisa Amelia II',
        'subtitle': '27 teman bersama',
        'mutualCount': 2,
      },
      {'name': '훈태', 'subtitle': '1 teman bersama', 'mutualCount': 1},
      {
        'name': 'Bintang Pratama',
        'subtitle': '2 teman bersama',
        'mutualCount': 1,
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      key: _drawerKey,
      drawer: const SideBar(),
      body: Column(
        children: [
          !context.isPhone
              ? const NavBar()
              : Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    border: Border(bottom: BorderSide(color: AppColors.border)),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          LucideIcons.menu,
                          color: AppColors.textPrimary,
                        ),
                        onPressed: () {
                          _drawerKey.currentState?.openDrawer();
                        },
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Facebook',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        LucideIcons.bell,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 12),
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.primarySoft,
                        child: Icon(LucideIcons.user, color: AppColors.primary),
                      ),
                    ],
                  ),
                ),

          Expanded(
            child: Row(
              children: [
                if (!context.isPhone) const Expanded(flex: 2, child: SideBar()),

                Expanded(
                  flex: 14,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    margin: !context.isPhone
                        ? EdgeInsets.all(Get.width * 0.015)
                        : EdgeInsets.zero,
                   
                    child: SingleChildScrollView(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 680),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Row(
                                  children: [
                                    const CircleAvatar(
                                      radius: 20,
                                      backgroundImage: AssetImage(
                                        'assets/images/img-bg.jpg',
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {},
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 12,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.background,
                                            borderRadius:
                                                BorderRadius.circular(30),
                                          ),
                                          child: const Text(
                                            'Apa yang Anda pikirkan?',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    InkWell(
                                      onTap: () {},
                                      borderRadius: BorderRadius.circular(8),
                                      child: const Icon(
                                        LucideIcons.video,
                                        color: Color(0xFFE4405F),
                                        size: 23,
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    InkWell(
                                      onTap: () {},
                                      borderRadius: BorderRadius.circular(8),
                                      child: const Icon(
                                        LucideIcons.image,
                                        color: Color(0xFF45BD62),
                                        size: 23,
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    InkWell(
                                      onTap: () {},
                                      borderRadius: BorderRadius.circular(8),
                                      child: const Icon(
                                        LucideIcons.smile,
                                        color: Color(0xFFF7A928),
                                        size: 23,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 12),

                              Story(),

                              const SizedBox(height: 16),

                              PostCard(),

                              const SizedBox(height: 16),

                              FriendList(suggestions: suggestions),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}