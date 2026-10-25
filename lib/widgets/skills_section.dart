import 'package:flutter/material.dart';

import '../data/profile_data.dart';
import '../learning/week_one_examples.dart';
import '../theme/app_theme.dart';
import 'section_card.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({required this.skills, super.key});

  final List<DeveloperSkill> skills;

  @override
  Widget build(BuildContext context) {
    final List<String> names =
        skills.map((DeveloperSkill skill) => skill.name).toList();

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SectionTitle(index: '02', title: 'Skills in progress'),
          const SizedBox(height: 12),
          Text(
            WeekOneExamples.skillSummary(names),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final bool useTwoColumns = constraints.maxWidth >= 620;
              final double itemWidth = useTwoColumns
                  ? (constraints.maxWidth - 12) / 2
                  : constraints.maxWidth;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: <Widget>[
                  // A collection-for creates one card for every List item.
                  for (int index = 0; index < skills.length; index++)
                    _SkillCard(
                      width: itemWidth,
                      index: index + 1,
                      skill: skills[index],
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SkillCard extends StatelessWidget {
  const _SkillCard({
    required this.width,
    required this.index,
    required this.skill,
  });

  final double width;
  final int index;
  final DeveloperSkill skill;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color foreground = Theme.of(context).colorScheme.onSurface;

    return Container(
      width: width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF242424) : AppColors.paper,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.line,
        ),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: AppColors.orange,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(skill.icon, color: AppColors.white, size: 21),
          ),
          const SizedBox(width: 13),
          // Flexible lets long skill names shrink safely on narrow phones.
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '0$index  /  LEARNING',
                  style: const TextStyle(
                    color: AppColors.orange,
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  skill.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: foreground,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.arrow_forward_rounded,
            size: 18,
            color: foreground.withValues(alpha: 0.48),
          ),
        ],
      ),
    );
  }
}
