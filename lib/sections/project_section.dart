import 'package:flutter/material.dart';
import '../wigets/card_project.dart';

class ProjectSection extends StatelessWidget {
  const ProjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 700;

    const projects = [
      CardProject(
        'My Portfolio using flutter',
        'A personal website presenting my profile and development information.',
        [
          'Personal profile',
          'Responsive website, app, window',
          'Flutter development',
        ],
        'lib/assets/myapp.png',
        'https://github.com/moshinosaur/My_Portfolio_Using_Flutter/tree/main',
      ),
      CardProject(
        'Café Shop Management System',
        'A collaborative desktop application developed with Kongka for managing café shop operations.',
        [
          'Product management',
          'Orders and checkout',
          'Payment management',
          'SQL Server database integration',
        ],
        'lib/assets/cafe_management.png',
        'https://github.com/kongka2212-lgtm/ProjectAssignment',
      ),
      CardProject(
        'Coffee Shop Database',
        'A database project designed to organize coffee shop information.',
        [
          'Database design',
          'SQL queries',
          'Data management',
        ],
        'lib/assets/coffee_database.png',
        'https://github.com/moshinosaur/coffee-shop-db',
      ),
      CardProject(
        'Java OOP Project',
        'An academic application developed to practice object-oriented programming.',
        [
          'Object-oriented programming',
          'Classes and objects',
          'Java application development',
        ],
        'lib/assets/java_project.png',
        'https://github.com/moshinosaur/myproject',
      ),
    ];

    return Container(
      width: double.infinity,
      color: const Color(0xFFF5F8FF),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 64,
        vertical: 64,
      ),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 950),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'My Projects',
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
                  color: const Color(0xFF2563EB),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Some of my recent work and academic projects.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Color(0xFF4A5268)),
              ),
              const SizedBox(height: 32),
              for (final project in projects)
                Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: project,
                ),
            ],
          ),
        ),
      ),
    );
  }
}