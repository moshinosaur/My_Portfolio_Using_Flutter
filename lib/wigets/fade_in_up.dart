import 'package:flutter/material.dart';

class FadeInUp extends StatelessWidget {
  const FadeInUp({super.key, required this.child, this.delay = 0});

  final Widget child;
  final int delay; // milliseconds

  @override
  Widget build(BuildContext context) {
    final total = delay + 700;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(delay / total, 1, curve: Curves.easeOutCubic),
      child: child,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
            child: child,
          ),
        );
      },
    );
  }
}