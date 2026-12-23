import 'package:flutter/material.dart';

class NavButton extends StatefulWidget {
  final String title;
  final VoidCallback onPressed;

  const NavButton({super.key, required this.title, required this.onPressed});

  @override
  State<NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<NavButton> {
  static const _blue = Color(0xFF1D4ED8);
  static const _dark = Color(0xFF131A2E);
  static const _duration = Duration(milliseconds: 250);

  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: AnimatedScale(
        scale: _hovered ? 1.1 : 1,
        duration: _duration,
        curve: Curves.easeOutBack,
        child: TextButton(
          onPressed: widget.onPressed,
          onHover: (value) => setState(() => _hovered = value),
          style: TextButton.styleFrom(
            overlayColor: _blue,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: const StadiumBorder(),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedDefaultTextStyle(
                duration: _duration,
                style: TextStyle(
                  color: _hovered ? _blue : _dark,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
                child: Text(widget.title),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: _duration,
                curve: Curves.easeOut,
                width: _hovered ? 24 : 0,
                height: 3,
                decoration: BoxDecoration(
                  color: _blue,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}