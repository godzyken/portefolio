import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/affichage/screen_size_detector.dart';
import '../../../../core/ui/widgets/responsive_text.dart';
import '../../../../core/ui/widgets/seo_wrapper.dart';
import '../../../parametres/themes/views/widgets/space_background.dart';
import '../../data/about_models.dart';
import '../../providers/about_provider.dart';

/// Page À propos (`/a-propos`) : cohérence du parcours et 7 compétences transversales.
class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

  IconData _iconFor(String key) => switch (key) {
        'business_center' => Icons.business_center_outlined,
        'fact_check' => Icons.fact_check_outlined,
        'hub' => Icons.hub_outlined,
        'forum' => Icons.forum_outlined,
        'code' => Icons.code_outlined,
        'extension' => Icons.extension_outlined,
        'timeline' => Icons.timeline_outlined,
        _ => Icons.check_circle_outline,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataAsync = ref.watch(aboutProvider);
    final info = ref.watch(responsiveInfoProvider);
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final secondary = theme.colorScheme.secondary;

    return SeoWrapper(
      title: 'À propos | Godzyken — Consultant AMOA & Architecte numérique',
      description:
          'Parcours cohérent de la conception et du DAO vers l’AMOA, l’architecture logicielle, Flutter et l’intégration IA raisonnée.',
      url: 'https://godzyken.github.io/portefolio/a-propos',
      child: SpaceBackground(
        primaryColor: primary,
        secondaryColor: secondary,
        starCount: 55,
        child: SafeArea(
          child: dataAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Erreur : $e')),
            data: (data) => SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: info.isMobile ? 16 : 36,
                vertical: info.isMobile ? 20 : 36,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroBanner(data: data),
                      const SizedBox(height: 24),
                      _BridgeCallout(
                        title: data.bridgeTitle,
                        body: data.bridgeBody,
                      ),
                      const SizedBox(height: 36),
                      ResponsiveText.headlineSmall(
                        data.journeyTitle,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 6),
                      ResponsiveText.bodyMedium(
                        data.journeySubtitle,
                        style: TextStyle(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.78),
                        ),
                      ),
                      const SizedBox(height: 20),
                      for (var i = 0; i < data.journeySteps.length; i++)
                        _JourneyCard(
                          index: i + 1,
                          step: data.journeySteps[i],
                        ),
                      const SizedBox(height: 28),
                      ResponsiveText.headlineSmall(
                        data.skillsTitle,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 6),
                      ResponsiveText.bodyMedium(
                        data.skillsSubtitle,
                        style: TextStyle(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.78),
                        ),
                      ),
                      const SizedBox(height: 18),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final w = constraints.maxWidth;
                          final cols = w >= 980
                              ? 3
                              : w >= 640
                                  ? 2
                                  : 1;
                          const spacing = 16.0;
                          final cardWidth = (w - spacing * (cols - 1)) / cols;
                          return Wrap(
                            spacing: spacing,
                            runSpacing: spacing,
                            children: [
                              for (final skill in data.transversalSkills)
                                SizedBox(
                                  width: cardWidth,
                                  child: _SkillCard(
                                    skill: skill,
                                    icon: _iconFor(skill.icon),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                      ResponsiveText.headlineSmall(
                        data.commitmentsTitle,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 16),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final w = constraints.maxWidth;
                          final cols = w >= 860 ? 3 : 1;
                          const spacing = 16.0;
                          final cardWidth = (w - spacing * (cols - 1)) / cols;
                          return Wrap(
                            spacing: spacing,
                            runSpacing: spacing,
                            children: [
                              for (final c in data.commitments)
                                SizedBox(
                                  width: cardWidth,
                                  child: _CommitmentCard(commitment: c),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                      const _FooterActions(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.data});

  final AboutData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: primary.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: primary.withValues(alpha: 0.4)),
            ),
            child: Text(
              data.badge,
              style: TextStyle(
                color: primary,
                fontWeight: FontWeight.w700,
                fontSize: 12,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 14),
          ResponsiveText.headlineMedium(
            data.title,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          ResponsiveText.titleMedium(
            data.subtitle,
            style: TextStyle(
              color: primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          for (final p in data.introParagraphs) ...[
            ResponsiveText.bodyLarge(
              p,
              style: TextStyle(
                height: 1.6,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _BridgeCallout extends StatelessWidget {
  const _BridgeCallout({
    required this.title,
    required this.body,
  });

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final secondary = theme.colorScheme.secondary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            secondary.withValues(alpha: 0.14),
            theme.colorScheme.primary.withValues(alpha: 0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: secondary.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.compare_arrows_rounded, color: secondary),
              const SizedBox(width: 10),
              Expanded(
                child: ResponsiveText.titleMedium(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ResponsiveText.bodyMedium(
            body,
            style: TextStyle(
              height: 1.55,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.88),
            ),
          ),
        ],
      ),
    );
  }
}

class _JourneyCard extends StatelessWidget {
  const _JourneyCard({
    required this.index,
    required this.step,
  });

  final int index;
  final JourneyStep step;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.22),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '0$index · ${step.era}',
                  style: TextStyle(
                    color: primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                step.domain,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.68),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ResponsiveText.titleLarge(
            step.title,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ResponsiveText.bodyMedium(
            step.summary,
            style: TextStyle(
              height: 1.55,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.lightbulb_outline, size: 17, color: primary),
              const SizedBox(width: 8),
              Expanded(
                child: ResponsiveText.bodySmall(
                  step.contribution,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.82),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SkillCard extends StatelessWidget {
  const _SkillCard({
    required this.skill,
    required this.icon,
  });

  final TransversalSkill skill;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.22),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: primary, size: 22),
          ),
          const SizedBox(height: 14),
          ResponsiveText.titleMedium(
            skill.title,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ResponsiveText.bodySmall(
            skill.description,
            style: TextStyle(
              height: 1.5,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.82),
            ),
          ),
        ],
      ),
    );
  }
}

class _CommitmentCard extends StatelessWidget {
  const _CommitmentCard({required this.commitment});

  final AboutCommitment commitment;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: primary.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.verified_user_outlined, size: 20, color: primary),
              const SizedBox(width: 8),
              Expanded(
                child: ResponsiveText.titleMedium(
                  commitment.title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ResponsiveText.bodySmall(
            commitment.description,
            style: TextStyle(
              height: 1.5,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.82),
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterActions extends StatelessWidget {
  const _FooterActions();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ResponsiveText.titleLarge(
            'Pour aller plus loin',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ResponsiveText.bodyMedium(
            'Consultez la frise complète des expériences ou échangeons directement sur votre besoin.',
            style: TextStyle(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              FilledButton.icon(
                onPressed: () => context.go('/contact'),
                icon: const Icon(Icons.mail_outline),
                label: const Text('Me contacter'),
              ),
              OutlinedButton.icon(
                onPressed: () => context.go('/experiences'),
                icon: const Icon(Icons.history_edu_outlined),
                label: const Text('Voir le parcours détaillé'),
              ),
              TextButton.icon(
                onPressed: () => context.go('/realisations'),
                icon: const Icon(Icons.work_outline),
                label: const Text('Voir les réalisations'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
