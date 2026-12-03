import 'package:flutter/material.dart';

import '../data/project_data.dart';
import '../theme/app_theme.dart';
import 'navigation_guide_screen.dart';
import 'project_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: const Key('home-scroll-view'),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
      children: <Widget>[
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1040),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _HomeHero(
                  onExploreNavigation: () {
                    // Navigator.push opens a new screen using a direct route.
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const NavigationGuideScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 14),
                const _WeekFiveStrip(),
                const SizedBox(height: 28),
                Text('02', style: _eyebrowStyle),
                const SizedBox(height: 6),
                Text(
                  'Selected work',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Tap a project to pass its data to a dedicated details screen.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 18),
                LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    final bool useGrid = constraints.maxWidth >= 720;
                    if (useGrid) {
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisExtent: 280,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                        ),
                        itemCount: developerProjects.length,
                        itemBuilder: (BuildContext context, int index) =>
                            _ProjectCard(project: developerProjects[index]),
                      );
                    }

                    return Column(
                      children: developerProjects
                          .map(
                            (DeveloperProject project) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _ProjectCard(project: project),
                            ),
                          )
                          .toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

const TextStyle _eyebrowStyle = TextStyle(
  color: AppColors.orange,
  fontSize: 12,
  fontWeight: FontWeight.w700,
  letterSpacing: 1.5,
);

class _HomeHero extends StatelessWidget {
  const _HomeHero({required this.onExploreNavigation});

  final VoidCallback onExploreNavigation;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.45),
        ),
      ),
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: 1),
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
        builder: (BuildContext context, double value, Widget? child) {
          return Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(0, 14 * (1 - value)),
              child: child,
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('01  ·  WEEK 05', style: _eyebrowStyle),
            const SizedBox(height: 16),
            Text(
              'Ideas become\ninteractive.',
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontSize: 44,
                  ),
            ),
            const SizedBox(height: 14),
            Text(
              'Explore my Flutter learning projects and see how navigation '
              'connects every screen into one clear experience.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 22),
            OutlinedButton.icon(
              key: const Key('navigation-guide-button'),
              onPressed: onExploreNavigation,
              icon: const Icon(Icons.route_outlined),
              label: const Text('How navigation works'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.onSurface,
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
                side: BorderSide(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekFiveStrip extends StatelessWidget {
  const _WeekFiveStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: const FittedBox(
        child: Text(
          'NAMED ROUTES  ·  DATA PASSING  ·  MULTIPLE SCREENS',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.1,
          ),
        ),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final DeveloperProject project;

  void _openDetails(BuildContext context) {
    // A named route opens the details screen and carries this project with it.
    Navigator.pushNamed(
      context,
      ProjectDetailsScreen.routeName,
      arguments: project,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      color: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(
          color: isDark ? const Color(0xFF343434) : AppColors.line,
        ),
      ),
      child: InkWell(
        key: Key('project-${project.name}'),
        onTap: () => _openDetails(context),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: project.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Icon(project.icon, color: project.color, size: 27),
                  ),
                  const Spacer(),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.ink,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.north_east_rounded,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                project.category,
                style: _eyebrowStyle.copyWith(fontSize: 10),
              ),
              const SizedBox(height: 7),
              Text(
                project.name,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 21,
                    ),
              ),
              const SizedBox(height: 7),
              Text(
                project.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 18),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: project.progress,
                  minHeight: 5,
                  color: project.color,
                  backgroundColor: project.color.withValues(alpha: 0.14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
