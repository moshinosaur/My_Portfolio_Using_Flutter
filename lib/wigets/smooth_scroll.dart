import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/// A vertical scroll view that glides when you use a mouse wheel.
/// Touch and trackpad scrolling keep their normal behavior.
class SmoothScrollView extends StatefulWidget {
  const SmoothScrollView({super.key, required this.child});

  final Widget child;

  @override
  State<SmoothScrollView> createState() => _SmoothScrollViewState();
}

class _SmoothScrollViewState extends State<SmoothScrollView> {
  final _controller = ScrollController();

  double _target = 0;
  bool _gliding = false;
  int _run = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    if (event.kind == PointerDeviceKind.trackpad) return;
    if (event.scrollDelta.dy == 0) return;

    // Handle the wheel here so the scroll view doesn't jump by itself.
    GestureBinding.instance.pointerSignalResolver.register(event, (_) {
      _glide(event.scrollDelta.dy);
    });
  }

  void _glide(double delta) {
    final position = _controller.position;

    // Add to the current target, so fast wheel turns build up.
    if (!_gliding) _target = position.pixels;
    _target = (_target + delta).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    if (_target == position.pixels) return;

    _gliding = true;
    final run = ++_run;

    _controller
        .animateTo(
      _target,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    )
        .whenComplete(() {
      if (run == _run) _gliding = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: _controller,
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerSignal: _onPointerSignal,
        child: SizedBox(width: double.infinity, child: widget.child),
      ),
    );
  }
}