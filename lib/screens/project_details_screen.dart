import 'package:flutter/material.dart';

import '../data/project_data.dart';
import '../theme/app_theme.dart';

class ProjectDetailsScreen extends StatelessWidget {
  const ProjectDetailsScreen({super.key});

  static const String routeName = '/project-details';

  @override
  Widget build(BuildContext context) {
    // ModalRoute receives the project sent from the Home screen.
    final Object? arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments is! DeveloperProject) {
      return const _MissingProjectScreen();
    }

    final DeveloperProject project = arguments;
    final int progressPercent = (project.progress * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PROJECT DETAILS',
          style: TextStyle(fontSize: 13, letterSpacing: 1.2),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 34),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: project.color,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(21),
                        ),
                        child: Icon(
                          project.icon,
                          color: AppColors.white,
                          size: 34,
                        ),
                      ),
                      const SizedBox(height: 40),
                      Text(
                        project.category,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        project.name,
                        key: const Key('details-project-name'),
                        style:
                            Theme.of(context).textTheme.displaySmall?.copyWith(
                                  color: AppColors.white,
                                  fontSize: 46,
                                ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _DetailsCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'THE IDEA',
                        style: TextStyle(
                          color: project.color,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.4,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        project.longDescription,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: <Widget>[
                          Text(
                            'LEARNING PROGRESS',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.1,
                                ),
                          ),
                          const Spacer(),
                          Text(
                            '$progressPercent%',
                            style: TextStyle(
                              color: project.color,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      LinearProgressIndicator(
                        value: project.progress,
                        minHeight: 7,
                        borderRadius: BorderRadius.circular(999),
                        color: project.color,
                        backgroundColor: project.color.withValues(alpha: 0.14),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _DetailsCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'TOOLS & SKILLS',
                        style: TextStyle(
                          color: project.color,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.4,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: project.technologies
                            .map(
                              (String technology) => Chip(
                                label: Text(technology),
                                avatar: Icon(
                                  Icons.check_circle_rounded,
                                  size: 17,
                                  color: project.color,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    key: const Key('details-back-button'),
                    // Navigator.pop returns to the previous screen.
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Back to projects'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailsCard extends StatelessWidget {
  const _DetailsCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: child,
    );
  }
}

class _MissingProjectScreen extends StatelessWidget {
  const _MissingProjectScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Project details')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Return home'),
        ),
      ),
    );
  }
}
