import 'package:flutter/material.dart';

import '../sections/about_section.dart';
import '../sections/contact_section.dart';
import '../sections/home_section.dart';
import '../sections/navButton.dart';
import '../sections/project_section.dart';
import '../sections/skill_section.dart';
import '../wigets/fade_in_up.dart';
import '../wigets/footer.dart';
import '../wigets/smooth_scroll.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _links = [
    'Home',
    'About',
    'Projects',
    'Skills',
    'Contact',
  ];

  final _keys = {
    for (final link in _links) link: GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 850;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        toolbarHeight: 75,
        backgroundColor: const Color(0xFFDCE7FF),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shadowColor: Colors.black12,
        scrolledUnderElevation: 2,
        titleSpacing: 30,

        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage(
                'lib/assets/baby_ice.jpg',
              ),
            ),
            SizedBox(width: 10),
            Text(
              'Kheng Khemrak',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 21,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),

        actions: [
          if (isMobile)
            _buildMenu()
          else
            for (final link in _links)
              NavButton(
                title: link,
                onPressed: () => _onSelect(link),
              ),

          SizedBox(width: isMobile ? 12 : 30),
        ],
      ),

      body: SmoothScrollView(
        child: Column(
          children: [
            FadeInUp(child: HomeSection(key: _keys['Home'])),
            FadeInUp(delay: 300, child: AboutSection(key: _keys['About'])),
            ProjectSection(key: _keys['Projects']),
            SkillSection(key: _keys['Skills']),
            ContactSection(key: _keys['Contact']),
            const Footer(),
          ],
        ),
      ), //body
    );
  }

  // MOBILE NAVIGATION MENU

  Widget _buildMenu() {
    return PopupMenuButton<String>(
      tooltip: 'Navigation menu',
      icon: const Icon(
        Icons.menu_rounded,
        color: Colors.blue,
        size: 28,
      ),
      color: Colors.white,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      onSelected: _onSelect,

      itemBuilder: (_) => [
        for (final link in _links)
          PopupMenuItem(
            value: link,
            child: Row(
              children: [
                Icon(
                  _getIcon(link),
                  color: Colors.blue,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Text(
                  link,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  // NAVIGATION ICONS

  IconData _getIcon(String link) {
    switch (link) {
      case 'Home':
        return Icons.home_outlined;
      case 'About':
        return Icons.person_outline;
      case 'Projects':
        return Icons.work_outline;
      case 'Skills':
        return Icons.code;
      case 'Contact':
        return Icons.mail_outline;
      default:
        return Icons.circle_outlined;
    }
  }

  // SCROLL TO SECTION

  void _onSelect(String link) {
    final target = _keys[link]?.currentContext;

    if (target == null) return;

    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      alignment: 0,
    );
  }
}