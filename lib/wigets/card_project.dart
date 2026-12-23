import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CardProject extends StatefulWidget {
  final String title;
  final String description;
  final List<String> features;
  final String imagePath;
  final String url;

  const CardProject(
      this.title,
      this.description,
      this.features,
      this.imagePath,
      this.url, {
        super.key,
      });

  @override
  State<CardProject> createState() => _CardProjectState();
}

class _CardProjectState extends State<CardProject> {
  bool _hovered = false;

  Future<void> _openLink() async {
    final uri = Uri.parse(widget.url);

    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open GitHub.'),
          ),
        );
      }
    }
  }

  // Shows the picture large. Close it with the X, the Close button,
  // a click anywhere, a swipe up or down, or Esc.
  void _openImage() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        void close() => Navigator.of(dialogContext).pop();

        return Dialog.fullscreen(
          backgroundColor: Colors.black87,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: close,
            onVerticalDragEnd: (details) {
              if ((details.primaryVelocity ?? 0).abs() > 300) close();
            },
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: IconButton.filled(
                        tooltip: 'Close',
                        onPressed: close,
                        iconSize: 32,
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                        ),
                        icon: const Icon(Icons.close),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: SizedBox(
                        width: double.infinity,
                        child: Image.asset(
                          widget.imagePath,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                          const Icon(
                            Icons.broken_image_outlined,
                            size: 60,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: close,
                      icon: const Icon(Icons.close),
                      label: const Text('Close'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(180, 52),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Color(0xFFE5EAF2),
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: _openImage,
                child: AnimatedScale(
                  scale: _hovered ? 1.04 : 1,
                  duration: const Duration(milliseconds: 200),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      width: 120,
                      height: 120,
                      child: Image.asset(
                        widget.imagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: const Color(0xFFDCE7FF),
                            child: const Icon(
                              Icons.image_outlined,
                              size: 40,
                              color: Colors.blue,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 20),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF26324A),
                    ),
                  ),

                  const SizedBox(height: 12),

                  ...widget.features.map(
                        (feature) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '•',
                            style: TextStyle(
                              color: Color(0xFF4A5268),
                              fontSize: 17,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              feature,
                              style: const TextStyle(
                                fontSize: 15,
                                color: Color(0xFF4A5268),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    widget.description,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: Color(0xFF4A5268),
                    ),
                  ),

                  const SizedBox(height: 12),

                  TextButton.icon(
                    onPressed: _openLink,
                    icon: const Icon(
                      Icons.code,
                      size: 18,
                    ),
                    label: const Text('View on GitHub'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.blue,
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}