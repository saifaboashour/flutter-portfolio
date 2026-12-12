import 'package:flutter/material.dart';

import '../../core/content/portfolio_models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/external_navigator.dart';
import 'widgets/code_decorations.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({
    super.key,
    required this.profile,
    required this.onViewProjects,
  });

  final PortfolioProfile profile;
  final VoidCallback onViewProjects;

  Future<void> _downloadCv(BuildContext context, String? path) async {
    if (path == null) return;

    final opened = await ExternalNavigator.openSiteRelative(
      path,
      preferDownload: true,
    );
    if (!context.mounted) return;
    if (!opened) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to open CV. Please try again.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _emailMe(BuildContext context) async {
    final opened = await ExternalNavigator.openMailto(
      profile.email,
      subject: 'Senior Flutter Engineer role',
    );
    if (!context.mounted) return;
    if (!opened) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to open email client.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 768;
    final nameStyle = compact ? textTheme.displayMedium : textTheme.displayLarge;

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: compact ? 420 : 520),
      child: Stack(
        children: [
          const Positioned.fill(child: FlutterGeometryBackdrop()),
          LayoutBuilder(
            builder: (context, constraints) {
              final sideBySide = constraints.maxWidth >= 760;
              final intro = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!sideBySide) ...[
                const Center(child: _ProfileAvatar(size: 112)),
                const SizedBox(height: AppSpacing.lg),
              ],
              // Decorative snippet only on wide layouts; on phones it pushes the CTAs down.
              if (sideBySide) ...[
                const CodeDecorations(),
                const SizedBox(height: AppSpacing.xl),
              ],
              Text(
                "Hi, I'm",
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.emerald,
                  fontFamily: 'JetBrainsMono',
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                profile.name,
                style: nameStyle?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text.rich(
                TextSpan(
                  style: (compact
                          ? textTheme.titleMedium
                          : textTheme.headlineMedium)
                      ?.copyWith(
                    fontFamily: 'JetBrainsMono',
                    fontWeight: FontWeight.w500,
                    height: 1.45,
                  ),
                  children: [
                    TextSpan(
                      text: 'final ',
                      style: TextStyle(
                        color: AppColors.emerald.withValues(alpha: 0.9),
                      ),
                    ),
                    const TextSpan(
                      text: 'role',
                      style: TextStyle(color: AppColors.offWhite),
                    ),
                    const TextSpan(
                      text: ' = ',
                      style: TextStyle(color: AppColors.mutedText),
                    ),
                    TextSpan(
                      text: "'${profile.title}'",
                      style: const TextStyle(color: AppColors.emerald),
                    ),
                    const TextSpan(
                      text: ';',
                      style: TextStyle(color: AppColors.mutedText),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                profile.subtitle,
                style: textTheme.titleMedium?.copyWith(
                  color: AppColors.mutedText,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 18,
                    color: AppColors.mutedText,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    profile.location,
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
              if (profile.proofPoints.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.lg),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final point in profile.proofPoints)
                      _ProofPill(label: point),
                  ],
                ),
              ],
              if (profile.availability != null) ...[
                const SizedBox(height: AppSpacing.lg),
                Text(
                  profile.availability!,
                  style: textTheme.bodyLarge?.copyWith(
                    color: AppColors.emerald,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: profile.hasCv
                        ? () => _downloadCv(context, profile.cvPublicPath)
                        : null,
                    icon: const Icon(Icons.download_outlined, size: 20),
                    label: const Text('Download CV'),
                  ),
                  OutlinedButton.icon(
                    onPressed: onViewProjects,
                    icon: const Icon(Icons.apps_outlined, size: 20),
                    label: const Text('View Projects'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _emailMe(context),
                    icon: const Icon(Icons.mail_outline, size: 20),
                    label: const Text('Email Me'),
                  ),
                ],
              ),
              if (profile.fullStackCvPublicPath != null) ...[
                const SizedBox(height: AppSpacing.sm),
                TextButton(
                  onPressed: () =>
                      _downloadCv(context, profile.fullStackCvPublicPath),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    foregroundColor: AppColors.mutedText,
                  ),
                  child: const Text(
                    'Hiring for a role with backend? Full-Stack CV (PDF)',
                    style: TextStyle(decoration: TextDecoration.underline),
                  ),
                ),
              ],
            ],
              );
              if (!sideBySide) return intro;
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: intro),
                  const SizedBox(width: AppSpacing.xl),
                  const Padding(
                    padding: EdgeInsets.only(top: AppSpacing.xl),
                    child: _ProfileAvatar(size: 200),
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

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.size});
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: AppColors.emerald, width: 2),
    ),
    child: ClipOval(
      // Scaled slightly so the purple ring baked into the avatar image is cropped.
      child: Transform.scale(
        scale: 1.14,
        child: Image.network(
        'https://avatars.githubusercontent.com/u/21100664?v=4',
        fit: BoxFit.cover,
        semanticLabel: 'Seif Abuashour',
        errorBuilder: (context, error, stackTrace) => const ColoredBox(
          color: AppColors.charcoal,
          child: Icon(Icons.person_outline, color: AppColors.emerald, size: 48),
        ),
      ),
      ),
    ),
  );
}

class _ProofPill extends StatelessWidget {
  const _ProofPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.xs + 2,
    ),
    decoration: BoxDecoration(
      color: AppColors.emerald.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(99),
      border: Border.all(color: AppColors.emerald.withValues(alpha: 0.45)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.check_circle_outline, size: 16, color: AppColors.emerald),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.offWhite,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ],
    ),
  );
}
