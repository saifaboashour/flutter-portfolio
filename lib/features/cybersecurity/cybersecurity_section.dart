import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../shared/widgets/section_header.dart';

/// Side interest: independent threat intelligence research.
/// Kept short so it supports, not competes with, the Flutter positioning.
class CybersecuritySection extends StatelessWidget {
  const CybersecuritySection({super.key});

  static const _capabilities = [
    'OSINT',
    'MISP',
    'n8n automation',
    'IOC enrichment',
    'Docker labs',
    'PostgreSQL',
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          indexLabel: '05.',
          title: 'Research',
          subtitle: 'Side interest outside client work.',
        ),
        const SizedBox(height: AppSpacing.lg),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.charcoal.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.outline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.shield_outlined, color: AppColors.emerald, size: 28),
              const SizedBox(height: AppSpacing.md),
              Text('Threat intelligence research', style: textTheme.titleLarge),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'I run independent cyber threat intelligence research on threats '
                'in Jordan and the wider Middle East, using a self-hosted MISP '
                'instance and n8n, PostgreSQL and Docker pipelines I built for '
                'collecting, enriching and validating indicators.',
                style: textTheme.bodyLarge?.copyWith(
                  color: AppColors.mutedText,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  for (final skill in _capabilities) Chip(label: Text(skill)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
