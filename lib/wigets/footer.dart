import 'package:flutter/material.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    const nameColor = Color(0xFF1E3A8A); // dark blue
    const textColor = Color(0xFF334155); // slate
    const mutedColor = Color(0xFF475569); // lighter slate

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFDCE7FF),
      ),
      child: const SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text.rich(
                TextSpan(
                  text: 'Designed & Developed by ',
                  children: [
                    TextSpan(
                      text: 'Kheng Khemrak',
                      style: TextStyle(
                        color: nameColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: textColor),
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 6),
                  Text(
                    'Built with Flutter',
                    style: TextStyle(fontSize: 12, color: mutedColor),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: 48,
                child: Divider(height: 1, color: Color(0xFFA5B4FC)),
              ),
              SizedBox(height: 10),
              Text(
                '© 2026 Kheng Khemrak. ',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: mutedColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}