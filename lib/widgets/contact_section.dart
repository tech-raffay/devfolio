import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/profile_data.dart';
import '../learning/week_one_examples.dart';
import '../theme/app_theme.dart';
import 'section_card.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({required this.profile, super.key});

  final ProfileData profile;

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  bool _isOpeningEmail = false;

  String _encodeQueryParameters(Map<String, String> parameters) {
    return parameters.entries
        .map(
          (MapEntry<String, String> entry) =>
              '${Uri.encodeComponent(entry.key)}=${Uri.encodeComponent(entry.value)}',
        )
        .join('&');
  }

  Future<void> _openEmail() async {
    if (_isOpeningEmail) {
      return;
    }

    setState(() => _isOpeningEmail = true);

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: widget.profile.email,
      query: _encodeQueryParameters(<String, String>{
        'subject': 'Hello Rafay — DevFolio',
        'body':
            'Hi Rafay,\n\nI found your developer portfolio and wanted to connect.',
      }),
    );

    bool opened = false;
    try {
      opened = await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    } catch (_) {
      opened = false;
    }

    if (!mounted) {
      return;
    }

    setState(() => _isOpeningEmail = false);

    if (!opened) {
      await Clipboard.setData(ClipboardData(text: widget.profile.email));
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No email app found. The email address was copied.'),
        ),
      );
    }
  }

  Future<void> _openGitHub() async {
    final Uri githubUri = Uri.parse(widget.profile.githubUrl);
    bool opened = false;

    try {
      opened = await launchUrl(
        githubUri,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }

    if (!mounted || opened) {
      return;
    }

    await Clipboard.setData(ClipboardData(text: widget.profile.githubUrl));
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Could not open GitHub. The profile link was copied.'),
      ),
    );
  }

  IconData _iconFor(String label) {
    if (label == 'Email') {
      return Icons.alternate_email_rounded;
    } else if (label == 'GitHub') {
      return Icons.code_rounded;
    } else if (label == 'Location') {
      return Icons.location_on_outlined;
    } else {
      return Icons.info_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool canReceiveEmail = WeekOneExamples.canReceiveEmail(
      isAvailable: widget.profile.isAvailable,
      email: widget.profile.email,
    );

    return SectionCard(
      backgroundColor: AppColors.orange,
      borderColor: AppColors.orange,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SectionTitle(
            index: '03',
            title: 'Let’s connect',
            foregroundColor: AppColors.white,
            accentColor: AppColors.white,
          ),
          const SizedBox(height: 22),
          Text(
            'Have an idea, a question, or just want to say hello?',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: AppColors.white,
                  fontSize: 31,
                ),
          ),
          const SizedBox(height: 12),
          const Text(
            'My inbox is open for learning opportunities and collaboration.',
            style: TextStyle(
              color: Color(0xFFFFE6D8),
              fontSize: 13,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final bool useRow = constraints.maxWidth >= 620;
              final double itemWidth = useRow
                  ? (constraints.maxWidth - 12) / 2
                  : constraints.maxWidth;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: widget.profile.contactDetails.entries
                    .map(
                      (MapEntry<String, String> entry) => _ContactCard(
                        width: itemWidth,
                        label: entry.key,
                        value: entry.value,
                        icon: _iconFor(entry.key),
                        onTap: entry.key == 'GitHub'
                            ? () => _openGitHub()
                            : entry.key == 'Email'
                                ? () => _openEmail()
                                : null,
                      ),
                    )
                    .toList(),
              );
            },
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              key: const Key('get-in-touch-button'),
              onPressed:
                  canReceiveEmail && !_isOpeningEmail ? _openEmail : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.ink,
                foregroundColor: AppColors.white,
                disabledBackgroundColor: AppColors.ink.withValues(alpha: 0.55),
              ),
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: _isOpeningEmail
                    ? const SizedBox(
                        key: Key('email-progress'),
                        width: 17,
                        height: 17,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.white,
                        ),
                      )
                    : const Icon(
                        Icons.arrow_outward_rounded,
                        key: Key('email-icon'),
                        size: 19,
                      ),
              ),
              label: Text(
                  _isOpeningEmail ? 'Opening email…' : 'Start a conversation'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.width,
    required this.label,
    required this.value,
    required this.icon,
    this.onTap,
  });

  final double width;
  final String label;
  final String value;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Material(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(17),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: <Widget>[
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.orange.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: AppColors.orange, size: 19),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        label.toUpperCase(),
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 8,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        value,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.ink,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                if (onTap != null) ...<Widget>[
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_outward_rounded,
                    color: AppColors.orange,
                    size: 17,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
