import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:portefolio/core/affichage/screen_size_detector.dart';
import 'package:portefolio/core/ui/widgets/responsive_text.dart';
import 'package:portefolio/core/ui/widgets/seo_wrapper.dart';
import 'package:portefolio/features/parametres/themes/views/widgets/space_background.dart';

import '../../providers/positioning_provider.dart';
import '../widgets/home_expertises_section.dart';
import '../widgets/home_featured_projects_section.dart';
import '../widgets/home_hero_section.dart';
import '../widgets/home_problems_section.dart';
import '../widgets/home_value_chain_section.dart';

/// Page d'accueil Godzyken orientée conseil AMOA, architecture et conversion B2B.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final info = ref.watch(responsiveInfoProvider);
    final theme = Theme.of(context);
    final positioningAsync = ref.watch(positioningProvider);

    return SeoWrapper(
      title:
          'Godzyken | Consultant AMOA & Architecte de solutions numériques et IA',
      description:
          'Du besoin métier à la solution opérationnelle : AMOA, architecture logicielle, développement Flutter, intégration IA et automatisation.',
      url: 'https://godzyken.github.io/portefolio/',
      child: SpaceBackground(
        primaryColor: theme.colorScheme.primary,
        secondaryColor: theme.colorScheme.secondary,
        starCount: 70,
        child: SafeArea(
          child: positioningAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 48, color: Colors.redAccent),
                    const SizedBox(height: 12),
                    ResponsiveText.bodyMedium(
                      'Impossible de charger le contenu d’accueil : $e',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () => ref.invalidate(positioningProvider),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Réessayer'),
                    ),
                  ],
                ),
              ),
            ),
            data: (data) => SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: info.isMobile ? 16 : 36,
                vertical: info.isMobile ? 20 : 36,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      HomeHeroSection(
                        brand: data.brand,
                        role: data.role,
                        tagline: data.tagline,
                        hero: data.hero,
                        isMobile: info.isMobile,
                      ),
                      const SizedBox(height: 52),
                      HomeProblemsSection(
                        problems: data.problems,
                        isMobile: info.isMobile,
                      ),
                      const SizedBox(height: 52),
                      HomeValueChainSection(steps: data.valueChain),
                      const SizedBox(height: 52),
                      HomeExpertisesSection(expertises: data.expertises),
                      const SizedBox(height: 52),
                      HomeFeaturedProjectsSection(
                        projects: data.featuredProjects,
                      ),
                      const SizedBox(height: 52),
                      _HomeFinalCta(isMobile: info.isMobile),
                      const SizedBox(height: 16),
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

class _HomeFinalCta extends StatelessWidget {
  const _HomeFinalCta({required this.isMobile});

  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Container(
      padding: EdgeInsets.all(isMobile ? 24 : 36),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            primary.withValues(alpha: 0.18),
            theme.colorScheme.surface.withValues(alpha: 0.9),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: primary.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          ResponsiveText.headlineSmall(
            'Parlons de votre projet numérique.',
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ResponsiveText.bodyMedium(
              'Une problématique métier, une application à concevoir, un système à moderniser ou un projet intégrant l’intelligence artificielle ? Présentez votre besoin pour identifier la meilleure approche. Prestations sur devis.',
              textAlign: isMobile ? TextAlign.center : TextAlign.start,
              style: TextStyle(
                height: 1.6,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
            children: [
              FilledButton.icon(
                onPressed: () => context.go('/contact'),
                icon: const Icon(Icons.mail_outline),
                label: const Text('Présenter mon projet'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => context.go('/diagnostic'),
                icon: const Icon(Icons.fact_check_outlined),
                label: const Text('Réaliser un diagnostic'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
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
