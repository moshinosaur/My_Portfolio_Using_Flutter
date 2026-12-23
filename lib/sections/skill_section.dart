import 'dart:math';

import 'package:flutter/material.dart';

class SkillSection extends StatefulWidget {
  const SkillSection({super.key});

  @override
  State<SkillSection> createState() => _SkillSectionState();
}

class _SkillSectionState extends State<SkillSection>
    with SingleTickerProviderStateMixin {
  static const _skills = [
    Skill('Flutter', 'lib/assets/flutter.png'),
    Skill('Dart', 'lib/assets/dart.png'),
    Skill('Java', 'lib/assets/java.png'),
    Skill('C#', 'lib/assets/csharp.png'),
    Skill('C++', 'lib/assets/cpp.png'),
    Skill('SQL Server', 'lib/assets/sqlserver.png'),
    Skill('Git', 'lib/assets/git.png'),
  ];

  static const _labelHeight = 34.0; // space under each circle for the name

  // Slow automatic spin: one full turn in 40 seconds
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 40),
  )..repeat();

  // Extra turn added by dragging
  double _extraTurn = 0;
  bool _dragging = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Hold left click: stop the auto spin
  void _onDragStart() {
    _controller.stop();
    setState(() => _dragging = true);
  }

  // Drag right -> skills go right, drag left -> skills go left
  void _onDragUpdate(double dx) {
    setState(() => _extraTurn -= dx / 800);
  }

  // Let go: auto spin starts again
  void _onDragEnd() {
    _controller.repeat();
    setState(() => _dragging = false);
  }

  @override
  Widget build(BuildContext context) {
    final width = min(MediaQuery.sizeOf(context).width - 48, 900.0);
    final circle = width < 600 ? 80.0 : 110.0; // size of one skill circle
    final radiusX = (width - circle) / 2; // oval width
    final radiusY = radiusX * 0.3; // oval height (flat = side view)
    final height = radiusY * 2 + circle + _labelHeight + 40;

    return Container(
      width: double.infinity,
      color: Color(0xFFF5F8FF),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
      child: Column(
        children: [
          const Text(
            'Skills & Technologies',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold,color: Colors.blue,),
          ),
          const SizedBox(height: 32),
          MouseRegion(
            cursor: _dragging
                ? SystemMouseCursors.grabbing
                : SystemMouseCursors.grab,
            child: GestureDetector(
              onHorizontalDragStart: (_) => _onDragStart(),
              onHorizontalDragUpdate: (details) =>
                  _onDragUpdate(details.delta.dx),
              onHorizontalDragEnd: (_) => _onDragEnd(),
              onHorizontalDragCancel: _onDragEnd,
              child: SizedBox(
                width: width,
                height: height,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    return buildOrbit(width, height, circle, radiusX, radiusY);
                  },
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }

  Widget buildOrbit(
      double width,
      double height,
      double circle,
      double radiusX,
      double radiusY,
      ) {
    // Work out where each skill is on the oval
    final items = <_Item>[];
    for (var i = 0; i < _skills.length; i++) {
      final turn = i / _skills.length + _controller.value + _extraTurn;
      final angle = 2 * pi * turn;
      items.add(_Item(_skills[i], cos(angle), sin(angle)));
    }

    // Back ones first, front ones last (so front is drawn on top)
    items.sort((a, b) => a.depth.compareTo(b.depth));
    final back = items.where((item) => item.depth < 0);
    final front = items.where((item) => item.depth >= 0);

    Widget place(_Item item) {
      // Front = big and clear, back = small and faded
      final scale = 0.7 + 0.3 * (item.depth + 1) / 2;
      final itemHeight = circle + _labelHeight;
      final x = width / 2 + radiusX * item.side - circle / 2;
      final y = height / 2 + radiusY * item.depth - itemHeight / 2;

      return Positioned(
        left: x,
        top: y,
        child: Opacity(
          opacity: 0.5 + 0.5 * (item.depth + 1) / 2,
          child: Transform.scale(
            scale: scale,
            child: buildSkill(item.skill, circle),
          ),
        ),
      );
    }

    return Stack(
      children: [
        buildOrbitRing(radiusX, radiusY),
        for (final item in back) place(item),
        buildSun(circle),
        for (final item in front) place(item),
      ],
    );
  }

  // The oval line
  Widget buildOrbitRing(double radiusX, double radiusY) {
    return Center(
      child: Container(
        width: radiusX * 2,
        height: radiusY * 2,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.elliptical(radiusX, radiusY)),
          border: Border.all(color: const Color(0xFFDCE7FF), width: 3),
        ),
      ),
    );
  }

  // The glowing center (like the sun)
  Widget buildSun(double circle) {
    return Center(
      child: Container(
        width: circle * 1.1,
        height: circle * 1.1,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const RadialGradient(
            colors: [Color(0xFF93C5FD), Color(0xFF1D4ED8)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withValues(alpha: 0.5),
              blurRadius: 40,
              spreadRadius: 8,
            ),
          ],
        ),
        child: const Text(
          'Skills',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // One skill: picture in a circle + name under it
  Widget buildSkill(Skill skill, double circle) {
    return SizedBox(
      width: circle,
      child: Column(
        children: [
          buildPicture(skill, circle),
          const SizedBox(height: 8),
          buildName(skill.name, circle),
        ],
      ),
    );
  }

  // The circle with the logo inside
  Widget buildPicture(Skill skill, double circle) {
    return Container(
      width: circle,
      height: circle,
      padding: EdgeInsets.all(circle / 5), // space around the picture
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.blue, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withValues(alpha: 0.3),
            blurRadius: 16,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Image.asset(
        skill.image,
        fit: BoxFit.contain,
        // If the picture is missing, show a simple icon instead
        errorBuilder: (context, error, stackTrace) {
          return const Icon(Icons.code, color: Colors.blue);
        },
      ),
    );
  }

  // The name label under the circle
  Widget buildName(String name, double circle) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFE3EAFF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        name,
        maxLines: 1,
        overflow: TextOverflow.visible,
        softWrap: false,
        style: TextStyle(
          fontSize: circle / 7.5,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF1D4ED8),
        ),
      ),
    );
  }
}

// One skill: its name and its picture path
class Skill {
  final String name;
  final String image;

  const Skill(this.name, this.image);
}

// Position of one skill on the oval
class _Item {
  final Skill skill;
  final double side; // -1 (left) to 1 (right)
  final double depth; // -1 (back) to 1 (front)

  _Item(this.skill, this.side, this.depth);
}