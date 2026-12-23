import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  static const _blue = Color(0xFF2563EB);
  static const _textStyle = TextStyle(
    fontSize: 16,
    height: 1.7,
    color: Color(0xFF4A5268),
  );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isNarrow = width < 900;
    final align = isNarrow ? TextAlign.center : TextAlign.start;

    final photo = Container(
      width: isNarrow ? 220 : 320,
      height: isNarrow ? 260 : 380,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x332563EB),
            blurRadius: 30,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Image.asset('lib/assets/baby_ice.jpg', fit: BoxFit.cover),
      ),
    );

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment:
      isNarrow ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        const Text(
          'About Me',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 56,
          height: 4,
          decoration: BoxDecoration(
            color: _blue,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Hi! I’m Kheng Khemrak, a fourth-year Information Technology '
              'student at the Royal University of Phnom Penh (RUPP), Cambodia. '
              'I’m a passionate Software Developer interested in building '
              'modern, user-friendly applications and solving real-world '
              'problems through technology.',
          style: _textStyle,
          textAlign: align,
        ),
        const SizedBox(height: 16),
        Text(
          'I have experience working with Flutter, Dart, C#, Java, and SQL '
              'Server, developing both mobile and desktop applications through '
              'academic and personal projects. I enjoy exploring new '
              'technologies and turning ideas into practical solutions. I’m '
              'always eager to learn, collaborate with others, and take on new '
              'challenges.',
          style: _textStyle,
          textAlign: align,
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: isNarrow ? WrapAlignment.center : WrapAlignment.start,
          children: [
            for (final skill in ['Flutter', 'Dart', 'C#', 'Java', 'SQL Server'])
              Chip(
                label: Text(skill),
                labelStyle: const TextStyle(
                  color: Color(0xFF1E3A8A),
                  fontWeight: FontWeight.w600,
                ),
                backgroundColor: const Color(0xFFDCE7FF),
                side: BorderSide.none,
                shape: const StadiumBorder(),
              ),
          ],
        ),
      ],
    );

    return Container(
      width: double.infinity,
      color: const Color(0xFFF5F8FF),
      padding: EdgeInsets.symmetric(
        horizontal: width < 700 ? 20 : 64,
        vertical: 64,
      ),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: isNarrow
              ? Column(
            children: [photo, const SizedBox(height: 32), content],
          )
              : Row(
            children: [
              Expanded(child: content),
              const SizedBox(width: 64),
              photo,
            ],
          ),
        ),
      ),
    );
  }
}