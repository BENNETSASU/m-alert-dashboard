// lib/widgets/layout/page_template.dart
import 'package:flutter/material.dart';
import '../../core/theme.dart';

/// Reusable page scaffold — consistent padding, title, optional actions,
/// and a scrollable body. Use this as the root of any admin page.
class PageTemplate extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> actions;
  final Widget body;
  final bool scrollable;

  const PageTemplate({
    super.key,
    required this.title,
    this.subtitle,
    this.actions = const [],
    required this.body,
    this.scrollable = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ───────────────────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.headlineM),
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(subtitle!, style: AppTextStyles.bodyM),
                    ],
                  ],
                ),
              ),
              if (actions.isNotEmpty) ...[
                const SizedBox(width: AppSpacing.md),
                ...actions,
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // ── Body ─────────────────────────────────────────────────────
          Expanded(
            child: scrollable
                ? SingleChildScrollView(child: body)
                : body,
          ),
        ],
      ),
    );
  }
}

/// A consistent card used inside pages for grouped content sections.
class SectionCard extends StatelessWidget {
  final String? title;
  final Widget child;
  final EdgeInsetsGeometry padding;

  const SectionCard({
    super.key,
    this.title,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.sm),
              child: Text(title!, style: AppTextStyles.headlineS),
            ),
            const Divider(height: 1),
          ],
          Padding(padding: padding, child: child),
        ],
      ),
    );
  }
}

/// Empty state widget for tables and lists with no data.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? message;
  final Widget? action;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.slate100,
              borderRadius: AppRadius.xl,
            ),
            child: Icon(icon, size: 36, color: AppColors.slate400),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(title, style: AppTextStyles.headlineS),
          if (message != null) ...[
            const SizedBox(height: 6),
            Text(message!,
                style: AppTextStyles.bodyM,
                textAlign: TextAlign.center),
          ],
          if (action != null) ...[
            const SizedBox(height: AppSpacing.lg),
            action!,
          ],
        ],
      ),
    );
  }
}

/// Status badge chip — reusable across all pages.
class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const StatusBadge({super.key, required this.label, required this.color});

  factory StatusBadge.active() =>
      const StatusBadge(label: 'Active', color: AppColors.success);
  factory StatusBadge.inactive() =>
      const StatusBadge(label: 'Inactive', color: AppColors.slate400);
  factory StatusBadge.pending() =>
      const StatusBadge(label: 'Pending', color: AppColors.warning);
  factory StatusBadge.danger(String label) =>
      StatusBadge(label: label, color: AppColors.danger);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: AppRadius.full,
      ),
      child: Text(
        label,
        style: AppTextStyles.bodyS.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
