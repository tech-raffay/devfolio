import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class NavigationGuideScreen extends StatelessWidget {
  const NavigationGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const List<(IconData, String, String)> steps = <(IconData, String, String)>[
      (
        Icons.touch_app_outlined,
        'Choose a project',
        'The Home screen stores the selected project in a Dart object.',
      ),
      (
        Icons.route_outlined,
        'Open a named route',
        'Navigator.pushNamed opens /project-details and sends that object.',
      ),
      (
        Icons.move_to_inbox_outlined,
        'Receive the data',
        'The details screen reads the project from ModalRoute arguments.',
      ),
      (
        Icons.arrow_back_rounded,
        'Return safely',
        'Navigator.pop closes the top screen and reveals Home again.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('HOW NAVIGATION WORKS')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 34),
        children: <Widget>[
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: AppColors.ink,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'WEEK 05 · NAVIGATION FLOW',
                          style: TextStyle(
                            color: AppColors.orange,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.3,
                          ),
                        ),
                        SizedBox(height: 14),
                        Text(
                          'Home → Details → Back',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 31,
                            height: 1.15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -1,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'A simple route stack keeps the journey predictable.',
                          style: TextStyle(
                            color: Color(0xFFBDBDBD),
                            fontSize: 14,
                            height: 1.55,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  ...steps.indexed.map(
                    ((int, (IconData, String, String)) entry) {
                      final int index = entry.$1;
                      final (IconData, String, String) step = entry.$2;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Card(
                          margin: EdgeInsets.zero,
                          elevation: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  width: 46,
                                  height: 46,
                                  decoration: BoxDecoration(
                                    color: AppColors.orange
                                        .withValues(alpha: 0.13),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Icon(step.$1, color: AppColors.orange),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        '0${index + 1}  ${step.$2}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(fontSize: 15),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        step.$3,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: const Text('Got it — return home'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
