import 'package:flutter/material.dart';

import '../data/profile_data.dart';
import '../theme/app_theme.dart';
import 'section_card.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({required this.profile, super.key});

  final ProfileData profile;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(27),
        child: Stack(
          children: <Widget>[
            const Positioned(
              top: 0,
              right: 36,
              child: SizedBox(
                width: 72,
                height: 7,
                child: ColoredBox(color: AppColors.orange),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(28),
              child: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  final bool isWide = constraints.maxWidth >= 700;
                  final Widget introduction = _Introduction(
                    profile: profile,
                    centered: !isWide,
                  );
                  final Widget avatar = _AvatarPanel(profile: profile);

                  if (isWide) {
                    return Row(
                      children: <Widget>[
                        Expanded(child: introduction),
                        const SizedBox(width: 36),
                        avatar,
                      ],
                    );
                  }

                  return Column(
                    children: <Widget>[
                      introduction,
                      const SizedBox(height: 28),
                      avatar,
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Introduction extends StatelessWidget {
  const _Introduction({required this.profile, required this.centered});

  final ProfileData profile;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final Color foreground = Theme.of(context).colorScheme.onSurface;
    final List<String> nameParts = profile.name.split(' ');
    final String firstName = nameParts.first;
    final String lastName = nameParts.skip(1).join(' ');

    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: <Widget>[
        RichText(
          key: const Key('profile-name'),
          textAlign: centered ? TextAlign.center : TextAlign.start,
          text: TextSpan(
            style: Theme.of(context).textTheme.displayLarge,
            children: <InlineSpan>[
              TextSpan(text: '$firstName\n'),
              TextSpan(
                text: lastName,
                style: const TextStyle(color: AppColors.orange),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          profile.role,
          textAlign: centered ? TextAlign.center : TextAlign.start,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: foreground,
                height: 1.35,
              ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            profile.bio,
            textAlign: centered ? TextAlign.center : TextAlign.start,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          spacing: 10,
          runSpacing: 10,
          children: <Widget>[
            _MiniFact(label: 'BASED IN', value: profile.location),
            const _MiniFact(label: 'FOCUS', value: 'MOBILE APPS'),
            const _MiniFact(label: 'TEAM', value: 'GDG'),
          ],
        ),
      ],
    );
  }
}

class _MiniFact extends StatelessWidget {
  const _MiniFact({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 8,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _AvatarPanel extends StatelessWidget {
  const _AvatarPanel({required this.profile});

  final ProfileData profile;

  @override
  Widget build(BuildContext context) {
    final double size = MediaQuery.sizeOf(context).width < 390 ? 220 : 270;

    return Container(
      width: size,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.orange,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          AspectRatio(
            aspectRatio: 1,
            // CircleAvatar demonstrates the Week 2 profile-image widget.
            child: CircleAvatar(
              backgroundColor: AppColors.white,
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: ClipOval(
                  child: SizedBox.expand(
                    child: Image.asset(
                      profile.imagePath,
                      key: const Key('profile-image'),
                      fit: BoxFit.cover,
                      semanticLabel: 'M. Raffay avatar',
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 11),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                'GDG APP TEAM',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                ),
              ),
              Icon(
                Icons.arrow_outward_rounded,
                size: 18,
                color: AppColors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
