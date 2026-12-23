import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../wigets/contact_form.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Color(0xFFF5F8FF),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      child: const Column(
        children: [
          Text(
            'Contact Me',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold,color: Colors.blue,),
          ),
          SizedBox(height: 8),
          Text(
            'I’m looking for an IT or software development internship.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: Color(0xFF4A5268)),
          ),
          SizedBox(height: 24),
          ContactForm(),
          const SizedBox(height: 20,),

          Text('or',
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFF4A5268),
            ),),
          const SizedBox(height: 20,),

          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [

              ContactBox(
                icon: Icons.telegram,
                title: 'Telegram',
                url: 'https://t.me/khemrakcc_fts',
              ),
              ContactBox(
                icon: Icons.facebook,
                title: 'Facebook',
                url:
                'https://www.facebook.com/share/14VBtR26UBC/?mibextid=wwXIfr',
              ),
            ],
          ),

        ],
      ),
    );
  }
}

class ContactBox extends StatefulWidget {
  const ContactBox({
    super.key,
    required this.icon,
    required this.title,
    required this.url,
  });

  final IconData icon;
  final String title;
  final String url;

  @override
  State<ContactBox> createState() => _ContactBoxState();
}

class _ContactBoxState extends State<ContactBox> {
  bool _hovered = false;

  Future<void> _open() async {
    await launchUrl(
      Uri.parse(widget.url),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = _hovered ? Colors.white : Colors.blue;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: _open,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 130,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: _hovered ? Colors.blue : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue),
          ),
          child: Column(
            children: [
              Icon(widget.icon, size: 28, color: color),
              const SizedBox(height: 8),
              Text(
                widget.title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}