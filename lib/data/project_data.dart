import 'package:flutter/material.dart';

/// A small model for the project data passed between screens in Week 5.
class DeveloperProject {
  const DeveloperProject({
    required this.name,
    required this.category,
    required this.description,
    required this.longDescription,
    required this.icon,
    required this.color,
    required this.technologies,
    required this.progress,
  });

  final String name;
  final String category;
  final String description;
  final String longDescription;
  final IconData icon;
  final Color color;
  final List<String> technologies;
  final double progress;
}

/// Sample learning projects displayed on the Home screen.
const List<DeveloperProject> developerProjects = <DeveloperProject>[
  DeveloperProject(
    name: 'DevFolio',
    category: 'FLUTTER · PORTFOLIO',
    description: 'A responsive developer profile with light and dark themes.',
    longDescription:
        'DevFolio turns a personal profile into a polished mobile experience. '
        'It combines reusable widgets, responsive layouts, custom typography, '
        'theme switching, and contact actions in one beginner-friendly project.',
    icon: Icons.person_outline_rounded,
    color: Color(0xFFFF6B2C),
    technologies: <String>['Flutter', 'Dart', 'Material 3'],
    progress: 1,
  ),
  DeveloperProject(
    name: 'TaskFlow',
    category: 'FLUTTER · PRODUCTIVITY',
    description: 'A focused task-planning concept for productive study days.',
    longDescription:
        'TaskFlow is a learning concept for organizing daily priorities and '
        'tracking progress. The interface focuses on clear hierarchy, quick '
        'actions, and a calm experience that keeps important work visible.',
    icon: Icons.task_alt_rounded,
    color: Color(0xFF6558F5),
    technologies: <String>['Flutter', 'Dart', 'UI/UX'],
    progress: 0.75,
  ),
  DeveloperProject(
    name: 'Weather Pulse',
    category: 'FLUTTER · API CONCEPT',
    description: 'A visual weather dashboard designed around quick insights.',
    longDescription:
        'Weather Pulse explores how a mobile interface can present current '
        'conditions, hourly forecasts, and useful highlights. It is designed '
        'as preparation for connecting Flutter applications to REST APIs.',
    icon: Icons.wb_sunny_outlined,
    color: Color(0xFF1FA2FF),
    technologies: <String>['Flutter', 'REST API', 'JSON'],
    progress: 0.55,
  ),
  DeveloperProject(
    name: 'Campus Connect',
    category: 'FULL STACK · CONCEPT',
    description: 'A community concept for sharing campus news and events.',
    longDescription:
        'Campus Connect is an early full-stack concept for helping students '
        'discover societies, events, and announcements. It connects Rafay’s '
        'mobile UI practice with future backend and database learning goals.',
    icon: Icons.groups_2_outlined,
    color: Color(0xFF00A884),
    technologies: <String>['Flutter', 'Backend', 'Database'],
    progress: 0.35,
  ),
];
