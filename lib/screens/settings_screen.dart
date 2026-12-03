import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    required this.isDarkMode,
    required this.onThemeToggle,
    super.key,
  });

  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _compactProjectCards = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: const Key('settings-scroll-view'),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 34),
      children: <Widget>[
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: AppColors.orange,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '03 · SETTINGS',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.4,
                        ),
                      ),
                      SizedBox(height: 14),
                      Text(
                        'Make it yours.',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 39,
                          height: 1.05,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -1.5,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Working controls demonstrate local StatefulWidget state.',
                        style: TextStyle(
                          color: Color(0xFFFFE1D1),
                          fontSize: 14,
                          height: 1.55,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'PREFERENCES',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.3,
                      ),
                ),
                const SizedBox(height: 10),
                _SettingsCard(
                  children: <Widget>[
                    SwitchListTile.adaptive(
                      key: const Key('dark-mode-setting'),
                      value: widget.isDarkMode,
                      onChanged: (bool value) => widget.onThemeToggle(),
                      secondary: const _SettingIcon(
                        icon: Icons.dark_mode_outlined,
                      ),
                      title: const Text('Dark appearance'),
                      subtitle: const Text('Use the dark DevFolio color theme'),
                    ),
                    const Divider(height: 1),
                    SwitchListTile.adaptive(
                      key: const Key('notifications-setting'),
                      value: _notificationsEnabled,
                      onChanged: (bool value) {
                        setState(() => _notificationsEnabled = value);
                      },
                      secondary: const _SettingIcon(
                        icon: Icons.notifications_none_rounded,
                      ),
                      title: const Text('Learning reminders'),
                      subtitle:
                          const Text('Receive reminders for weekly goals'),
                    ),
                    const Divider(height: 1),
                    SwitchListTile.adaptive(
                      key: const Key('compact-setting'),
                      value: _compactProjectCards,
                      onChanged: (bool value) {
                        setState(() => _compactProjectCards = value);
                      },
                      secondary: const _SettingIcon(
                        icon: Icons.view_agenda_outlined,
                      ),
                      title: const Text('Compact cards'),
                      subtitle:
                          const Text('A practice preference for app state'),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(
                  'ABOUT THIS BUILD',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.3,
                      ),
                ),
                const SizedBox(height: 10),
                const _SettingsCard(
                  children: <Widget>[
                    ListTile(
                      leading: _SettingIcon(icon: Icons.route_outlined),
                      title: Text('DevFolio · Week 6'),
                      subtitle: Text('Lists, grids and reusable widgets'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: _SettingIcon(icon: Icons.code_rounded),
                      title: Text('Built with Flutter & Dart'),
                      subtitle: Text('Version 1.6.0'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}

class _SettingIcon extends StatelessWidget {
  const _SettingIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: AppColors.orange.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(icon, color: AppColors.orange, size: 22),
    );
  }
}
