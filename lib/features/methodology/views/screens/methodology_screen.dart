import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/affichage/screen_size_detector.dart';
import '../../../../core/ui/widgets/responsive_text.dart';
import '../../../../core/ui/widgets/seo_wrapper.dart';
import '../../../parametres/themes/views/widgets/space_background.dart';
import '../../data/methodology_models.dart';
import '../../providers/methodology_provider.dart';

/// Page Méthodologie : 7 phases de mission, implication client et encadré AMOA.
class MethodologyScreen extends ConsumerWidget {
  const MethodologyScreen({super.key});

  IconData _iconFor(String key) => switch (key) {
        'explore' => Icons.explore_outlined,
        'fact_check' => Icons.fact_check_outlined,
        'assignment' => Icons.assignment_outlined,
        'architecture' => Icons.architecture_outlined,
        'code' => Icons.code_outlined,
        'verified' => Icons.verified_outlined,
        'rocket_launch' => Icons.rocket_launch_outlined,
        _ => Icons.check_circle_outline,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataAsync = ref.watch(methodologyProvider);
    final info = ref.watch(responsiveInfoProvider);
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return SeoWrapper(
      title: 'Méthodologie — 7 phases de mission | Godzyken',
      description:
          'Comment se déroule une mission Godzyken : sept phases claires, points de validation et implication indispensable du client.',
      url: 'https://godzyken.github.io/portefolio/methodologie',
      child: SpaceBackground(
        primaryColor: primary,
        secondaryColor: theme.colorScheme.secondary,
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
                      // En-tête
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: primary.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: primary.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Text(
                          'MÉTHODE EN 7 PHASES',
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
                      const SizedBox(height: 10),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 800),
                        child: ResponsiveText.bodyLarge(
                          data.subtitle,
                          style: TextStyle(
                            height: 1.6,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.82),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Encadré pédagogique central
                      _PedagogicalCallout(quote: data.pedagogicalQuote),
                      const SizedBox(height: 32),

                      // Les 7 phases
                      for (var i = 0; i < data.phases.length; i++)
                        _PhaseTimelineItem(
                          phase: data.phases[i],
                          icon: _iconFor(data.phases[i].icon),
                          isLast: i == data.phases.length - 1,
                        ),
                      const SizedBox(height: 32),

                      // Implication du client
                      _ClientInvolvementCard(data: data),
                      const SizedBox(height: 28),

                      // Actions finales
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          FilledButton.icon(
                            onPressed: () => context.go('/contact'),
                            icon: const Icon(Icons.mail_outline),
                            label: const Text('Présenter mon projet'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => context.go('/diagnostic'),
                            icon: const Icon(Icons.fact_check_outlined),
                            label: const Text('Demander un diagnostic'),
                          ),
                        ],
                      ),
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

class _PedagogicalCallout extends StatelessWidget {
  const _PedagogicalCallout({required this.quote});

  final String quote;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            primary.withValues(alpha: 0.2),
            theme.colorScheme.surface.withValues(alpha: 0.92),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: primary.withValues(alpha: 0.45), width: 1.4),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.balance_outlined, color: primary, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              quote,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PhaseTimelineItem extends StatelessWidget {
  const _PhaseTimelineItem({
    required this.phase,
    required this.icon,
    required this.isLast,
  });

  final MethodologyPhase phase;
  final IconData icon;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final secondary = theme.colorScheme.secondary;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: primary.withValues(alpha: 0.16),
                  border: Border.all(color: primary, width: 1.8),
                ),
                child: Icon(icon, color: primary, size: 20),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: primary.withValues(alpha: 0.25),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 18),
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
                  Text(
                    'PHASE ${phase.number}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.9,
                      color: primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  ResponsiveText.titleLarge(
                    phase.title,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  ResponsiveText.bodyMedium(
                    phase.summary,
                    style: TextStyle(
                      height: 1.5,
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.88),
                    ),
                  ),
                  const SizedBox(height: 14),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 680;
                      final godzykenBox = _RoleBox(
                        label: 'Intervention Godzyken',
                        text: phase.godzykenRole,
                        color: primary,
                      );
                      final clientBox = _RoleBox(
                        label: 'Contribution attendue du client',
                        text: phase.clientRole,
                        color: secondary,
                      );

                      if (!isWide) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            godzykenBox,
                            const SizedBox(height: 10),
                            clientBox,
                          ],
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: godzykenBox),
                          const SizedBox(width: 12),
                          Expanded(child: clientBox),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      _MetaTag(
                        icon: Icons.description_outlined,
                        label: 'Livrable : ${phase.deliverable}',
                      ),
                      _MetaTag(
                        icon: Icons.check_circle_outline,
                        label: 'Validation : ${phase.validationGate}',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleBox extends StatelessWidget {
  const _RoleBox({
    required this.label,
    required this.text,
    required this.color,
  });

  final String label;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(height: 1.45),
          ),
        ],
      ),
    );
  }
}

class _MetaTag extends StatelessWidget {
  const _MetaTag({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color:
            theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: theme.colorScheme.onSurface),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ClientInvolvementCard extends StatelessWidget {
  const _ClientInvolvementCard({required this.data});

  final MethodologyData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final secondary = theme.colorScheme.secondary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: secondary.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.handshake_outlined, color: secondary, size: 24),
              const SizedBox(width: 10),
              Expanded(
                child: ResponsiveText.titleLarge(
                  data.clientInvolvementTitle,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ResponsiveText.bodyMedium(
            data.clientInvolvementIntro,
            style: TextStyle(
              height: 1.55,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 700 ? 2 : 1;
              const spacing = 12.0;
              final itemWidth =
                  (constraints.maxWidth - spacing * (cols - 1)) / cols;
              return Wrap(
                spacing: spacing,
                runSpacing: 10,
                children: [
                  for (final item in data.clientResponsibilities)
                    SizedBox(
                      width: itemWidth,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 18,
                            color: secondary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: ResponsiveText.bodyMedium(item)),
                        ],
                      ),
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
