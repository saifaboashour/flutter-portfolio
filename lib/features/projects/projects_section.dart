import 'package:flutter/material.dart';

import '../../core/content/portfolio_models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/external_navigator.dart';
import '../../shared/widgets/section_header.dart';
import 'widgets/project_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key, required this.projects});

  final List<ProjectItem> projects;

  @override
  Widget build(BuildContext context) {
    final featured = projects.where((p) => p.featured).toList();
    final other = projects.where((p) => !p.featured).toList();
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width >= 1024
        ? 2
        : width >= 600
            ? 2
            : 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          indexLabel: '03.',
          title: 'Projects',
          subtitle: 'Featured work, production apps first.',
        ),
        const SizedBox(height: AppSpacing.lg),
        LayoutBuilder(
          builder: (context, constraints) {
            final spacing = AppSpacing.lg;
            final itemWidth = crossAxisCount == 1
                ? constraints.maxWidth
                : (constraints.maxWidth - spacing) / 2;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final project in featured)
                  SizedBox(
                    width: itemWidth,
                    child: ProjectCard(project: project),
                  ),
              ],
            );
          },
        ),
        if (other.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xl),
          Text('Other work', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Independent products and web projects.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          for (final project in other) _OtherWorkRow(project: project),
        ],
      ],
    );
  }
}

class _OtherWorkRow extends StatelessWidget {
  const _OtherWorkRow({required this.project});

  final ProjectItem project;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final link = project.liveUrl ?? project.repoUrl ?? project.appStoreUrl;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.charcoal.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(project.title, style: textTheme.titleMedium),
              Text(
                project.category,
                style: textTheme.bodySmall?.copyWith(color: AppColors.emerald),
              ),
              if (project.status != null)
                Text(
                  '· ${project.status!}',
                  style: textTheme.bodySmall,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(project.description, style: textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            project.technologies.join(' · '),
            style: textTheme.bodySmall?.copyWith(color: AppColors.mutedText),
          ),
          if (link != null)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => ExternalNavigator.openUri(Uri.parse(link)),
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text(project.liveUrl != null ? 'Live' : 'Code'),
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
              ),
            ),
        ],
      ),
    );
  }
}
