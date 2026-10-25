import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SectionCard extends StatelessWidget {
  const SectionCard({
    required this.child,
    super.key,
    this.padding = const EdgeInsets.all(26),
    this.backgroundColor,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color surface =
        backgroundColor ?? (isDark ? const Color(0xFF1D1D1D) : AppColors.white);

    // Card is a Week 2 Material widget. Padding keeps its content away
    // from the rounded edge while still allowing padding-free hero cards.
    return Card(
      margin: EdgeInsets.zero,
      color: surface,
      elevation: isDark ? 0 : 1,
      shadowColor: AppColors.ink.withValues(alpha: 0.10),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: BorderSide(
          color: borderColor ??
              (isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.line),
        ),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    required this.index,
    required this.title,
    super.key,
    this.foregroundColor,
    this.accentColor = AppColors.orange,
  });

  final String index;
  final String title;
  final Color? foregroundColor;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final Color foreground =
        foregroundColor ?? Theme.of(context).colorScheme.onSurface;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            index,
            style: TextStyle(
              color: accentColor,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: foreground,
                ),
          ),
        ),
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: accentColor.withValues(alpha: 0.45)),
          ),
          child: Icon(
            Icons.arrow_outward_rounded,
            size: 17,
            color: accentColor,
          ),
        ),
      ],
    );
  }
}
