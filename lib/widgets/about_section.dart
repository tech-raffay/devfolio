import 'package:flutter/material.dart';

import '../data/profile_data.dart';
import '../learning/week_one_examples.dart';
import '../theme/app_theme.dart';
import 'section_card.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({required this.profile, super.key});

  final ProfileData profile;

  @override
  Widget build(BuildContext context) {
    final int completed =
        WeekOneExamples.countCompletedMilestones(profile.milestones);
    final double progress = WeekOneExamples.completionRatio(profile.milestones);
    final String level = WeekOneExamples.learningLevel(profile.completedTopics);

    return SectionCard(
      backgroundColor: AppColors.ink,
      borderColor: AppColors.ink,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SectionTitle(
            index: '01',
            title: 'About my journey',
            foregroundColor: AppColors.white,
          ),
          const SizedBox(height: 28),
          Container(
            width: 46,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.orange,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'I’m learning to turn clear ideas into useful mobile experiences.',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: AppColors.white,
                  fontSize: 32,
                ),
          ),
          const SizedBox(height: 18),
          Text(
            profile.about,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: const Color(0xFFB8B8B8),
                ),
          ),
          const SizedBox(height: 28),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final double itemWidth = constraints.maxWidth >= 700
                  ? (constraints.maxWidth - 24) / 3
                  : constraints.maxWidth >= 440
                      ? (constraints.maxWidth - 12) / 2
                      : constraints.maxWidth;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: <Widget>[
                  _StatCard(
                    width: itemWidth,
                    value: '$completed/${profile.milestones.length}',
                    label: 'MILESTONES',
                  ),
                  _StatCard(
                    width: itemWidth,
                    value: '${profile.weeklyGoalHours.toStringAsFixed(0)}H',
                    label: 'WEEKLY GOAL',
                  ),
                  _StatCard(
                    width: itemWidth,
                    value: level,
                    label: 'CURRENT STAGE',
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Row(
            children: <Widget>[
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: Colors.white.withValues(alpha: 0.12),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppColors.orange),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(
                  color: AppColors.orange,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.width,
    required this.value,
    required this.label,
  });

  final double width;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.inkSoft,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 21,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.orangeSoft,
              fontSize: 9,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}
