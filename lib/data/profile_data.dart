import 'package:flutter/material.dart';

/// One skill and the visual details used to display it.
class DeveloperSkill {
  const DeveloperSkill({
    required this.name,
    required this.icon,
    required this.color,
  });

  final String name;
  final IconData icon;
  final Color color;
}

/// All personal information lives in one place so it is easy to update.
class ProfileData {
  const ProfileData({
    required this.name,
    required this.role,
    required this.bio,
    required this.about,
    required this.email,
    required this.githubUrl,
    required this.location,
    required this.imagePath,
    required this.skills,
    required this.completedTopics,
    required this.weeklyGoalHours,
    required this.isAvailable,
    required this.milestones,
  });

  final String name;
  final String role;
  final String bio;
  final String about;
  final String email;
  final String githubUrl;
  final String location;
  final String imagePath;
  final List<DeveloperSkill> skills;
  final int completedTopics;
  final double weeklyGoalHours;
  final bool isAvailable;
  final List<bool> milestones;

  /// A Map pairs each contact label with the current profile value.
  Map<String, String> get contactDetails => <String, String>{
        'Email': email,
        'GitHub': githubUrl.replaceFirst('https://', ''),
        'Location': location,
      };
}

/// Edit this object to personalize the complete application.
const ProfileData rafayProfile = ProfileData(
  name: 'M. Raffay',
  role: 'Flutter Developer in Training | GDG App Team Member',
  bio: 'A passionate Computer Science student exploring Flutter, Dart, and '
      'mobile app development. I enjoy transforming creative ideas into useful '
      'digital experiences.',
  about: 'I am a Computer Science student building strong programming '
      'foundations one project at a time. My current focus is creating '
      'thoughtful mobile interfaces with Flutter and writing clean Dart. I am '
      'also expanding into full-stack development by learning responsive web '
      'interfaces, REST APIs, server-side logic, database fundamentals, and '
      'how these pieces connect to deliver complete end-to-end products.',
  email: 'raffayakhtar456@gmail.com',
  githubUrl: 'https://github.com/tech-raffay',
  location: 'Pakistan',
  imagePath: 'assets/images/avatar_rafay.png',
  completedTopics: 7,
  weeklyGoalHours: 6.0,
  isAvailable: true,
  milestones: <bool>[true, true, true, true, true, false, false, false],
  skills: <DeveloperSkill>[
    DeveloperSkill(
        name: 'Dart', icon: Icons.code_rounded, color: Color(0xFF29B6F6)),
    DeveloperSkill(
        name: 'Flutter',
        icon: Icons.flutter_dash_rounded,
        color: Color(0xFF42A5F5)),
    DeveloperSkill(
        name: 'Python',
        icon: Icons.data_object_rounded,
        color: Color(0xFFFFCA28)),
    DeveloperSkill(
        name: 'Java', icon: Icons.coffee_rounded, color: Color(0xFFFF7043)),
    DeveloperSkill(
        name: 'UI/UX Basics',
        icon: Icons.palette_outlined,
        color: Color(0xFFB66DFF)),
    DeveloperSkill(
        name: 'Problem Solving',
        icon: Icons.psychology_alt_outlined,
        color: Color(0xFF26D0CE)),
  ],
);
