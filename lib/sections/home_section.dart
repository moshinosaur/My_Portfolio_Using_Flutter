
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


class HomeSection extends StatelessWidget {
  const HomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 56,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFDCE7FF),
            Color(0xFFF5F8FF),
          ],
        ),
      ),
      child: const Column(
        children: [
          FloatingAvatar(),
          SizedBox(height: 24),

          Text(
            'Kheng Khemrak',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 8),

          Text(
            'Flutter Developer',
            style: TextStyle(fontSize: 18),
          ),

          SizedBox(height: 28),

          Wrap(
            spacing: 16,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              SocialButton(
                'Facebook',
                FontAwesomeIcons.facebook,
                'https://www.facebook.com/share/14VBtR26UBC/?mibextid=wwXIfr',
              ),
              SocialButton(
                'Telegram',
                FontAwesomeIcons.telegram,
                'https://t.me/khemrakcc_fts',
              ),

              SocialButton(
                'GitHub',
                FontAwesomeIcons.github,
                'https://github.com/moshinosaur',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// SOCIAL BUTTON

class SocialButton extends StatefulWidget {
  const SocialButton(
      this.title,
      this.icon,
      this.url, {
        super.key,
      });

  final String title;
  final FaIconData icon;
  final String url;

  @override
  State<SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<SocialButton> {
  bool _hovered = false;

  Future<void> _openUrl() async {
    final uri = Uri.parse(widget.url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _hovered ? 1.1 : 1,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutBack,
      child: OutlinedButton.icon(
        onPressed: _openUrl,
        onHover: (value) {
          setState(() {
            _hovered = value;
          });
        },
        style: OutlinedButton.styleFrom(
          backgroundColor:
          _hovered ? Colors.blue : Colors.white,
          foregroundColor:
          _hovered ? Colors.white : Colors.blue,
          side: const BorderSide(
            color: Colors.blue,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
        icon: FaIcon(
          widget.icon,
          size: 20,
        ),
        label: Text(widget.title),
      ),
    );
  }
}

// FLOATING AVATAR

class FloatingAvatar extends StatefulWidget {
  const FloatingAvatar({super.key});

  @override
  State<FloatingAvatar> createState() =>
      _FloatingAvatarState();
}

class _FloatingAvatarState extends State<FloatingAvatar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
  AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(0, -0.07),
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Curves.easeInOut,
        ),
      ),
      child: const CircleAvatar(
        radius: 95,
        backgroundColor: Colors.blue,
        child: CircleAvatar(
          radius: 90,
          backgroundImage: AssetImage(
            'lib/assets/baby_ice.jpg',
          ),
        ),
      ),
    );
  }
}
