import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Browser-like zoom for the whole app.
///
/// - Ctrl (Cmd on Mac) with + / - / 0
/// - Ctrl + mouse wheel
/// - Pinch on a trackpad or touch screen
class BrowserZoom extends StatefulWidget {
  const BrowserZoom({super.key, required this.child});

  final Widget child;

  @override
  State<BrowserZoom> createState() => _BrowserZoomState();
}

class _BrowserZoomState extends State<BrowserZoom> {
  static const _minScale = 0.5;
  static const _maxScale = 2.0;
  static const _step = 0.1;

  double _scale = 1.0;
  bool _ctrlDown = false;
  bool _animate = true;

  // Touch pinch
  final Map<int, Offset> _touches = {};
  double _startDistance = 0;
  double _startScale = 1.0;

  // Trackpad pinch
  double _panZoomStartScale = 1.0;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

  // animate: true glides to the new size (keys, wheel).
  // animate: false follows the fingers directly (pinch).
  void _setScale(double value, {bool animate = true}) {
    final next = value.clamp(_minScale, _maxScale).toDouble();
    if (next == _scale) return;

    setState(() {
      _animate = animate;
      _scale = next;
    });
  }

  bool _onKey(KeyEvent event) {
    final keyboard = HardwareKeyboard.instance;
    final ctrl = keyboard.isControlPressed || keyboard.isMetaPressed;

    if (ctrl != _ctrlDown) setState(() => _ctrlDown = ctrl);

    if (!ctrl || event is KeyUpEvent) return false;

    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.equal ||
        key == LogicalKeyboardKey.add ||
        key == LogicalKeyboardKey.numpadAdd) {
      _setScale(_scale + _step);
      return true;
    }

    if (key == LogicalKeyboardKey.minus ||
        key == LogicalKeyboardKey.numpadSubtract) {
      _setScale(_scale - _step);
      return true;
    }

    if (key == LogicalKeyboardKey.digit0 ||
        key == LogicalKeyboardKey.numpad0) {
      _setScale(1.0);
      return true;
    }

    return false;
  }

  void _onPointerSignal(PointerSignalEvent event) {
    if (event is PointerScaleEvent) {
      // Limit each step so one wheel click can't make a big jump.
      final factor = event.scale.clamp(0.9, 1.1).toDouble();
      _setScale(_scale * factor);
    } else if (event is PointerScrollEvent && _ctrlDown) {
      _setScale(_scale * math.exp(-event.scrollDelta.dy / 1000));
    }
  }

  void _onPointerDown(PointerDownEvent event) {
    if (event.kind != PointerDeviceKind.touch) return;

    _touches[event.pointer] = event.position;

    if (_touches.length == 2) {
      _startDistance = _distance();
      _startScale = _scale;
    }
  }

  void _onPointerMove(PointerMoveEvent event) {
    if (!_touches.containsKey(event.pointer)) return;

    _touches[event.pointer] = event.position;

    if (_touches.length == 2 && _startDistance > 0) {
      _setScale(
        _startScale * _distance() / _startDistance,
        animate: false,
      );
    }
  }

  void _onPointerEnd(PointerEvent event) {
    _touches.remove(event.pointer);
  }

  double _distance() {
    final points = _touches.values.toList();
    return (points[0] - points[1]).distance;
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerSignal: _onPointerSignal,
      onPointerDown: _onPointerDown,
      onPointerMove: _onPointerMove,
      onPointerUp: _onPointerEnd,
      onPointerCancel: _onPointerEnd,
      onPointerPanZoomStart: (_) => _panZoomStartScale = _scale,
      onPointerPanZoomUpdate: (event) {
        if (event.scale != 1.0) {
          _setScale(_panZoomStartScale * event.scale, animate: false);
        }
      },
      // Stops the page from scrolling while Ctrl + wheel is zooming.
      child: AbsorbPointer(
        absorbing: _ctrlDown,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(end: _scale),
          duration: _animate
              ? const Duration(milliseconds: 220)
              : Duration.zero,
          curve: Curves.easeOutCubic,
          child: widget.child,
          builder: (context, scale, child) => _buildZoomed(context, scale, child!),
        ),
      ),
    );
  }

  // Lay the app out at a smaller or larger size, then scale it to fit the
  // window. This makes the layout reflow like browser zoom.
  Widget _buildZoomed(BuildContext context, double scale, Widget child) {
    final media = MediaQuery.of(context);
    final size = media.size / scale;

    return FittedBox(
      fit: BoxFit.fill,
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: size.width,
        height: size.height,
        child: MediaQuery(
          data: media.copyWith(
            size: size,
            devicePixelRatio: media.devicePixelRatio * scale,
            padding: media.padding / scale,
            viewPadding: media.viewPadding / scale,
            viewInsets: media.viewInsets / scale,
          ),
          child: child,
        ),
      ),
    );
  }
}