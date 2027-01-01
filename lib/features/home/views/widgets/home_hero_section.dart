import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/ui/widgets/responsive_text.dart';
import '../../data/positioning_models.dart';

class HomeHeroSection extends StatelessWidget {
  const HomeHeroSection({
    super.key,
    required this.brand,
    required this.role,
    required this.tagline,
    required this.hero,
    required this.isMobile,
  });

  final String brand;
  final String role;
  final String tagline;
  final HeroContent hero;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final secondary = theme.colorScheme.secondary;

    return Container(
      padding: EdgeInsets.all(isMobile ? 24 : 44),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.colorScheme.surface.withValues(alpha: 0.90),
            primary.withValues(alpha: 0.10),
            theme.colorScheme.surface.withValues(alpha: 0.88),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: primary.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          // Identité & posture
          Wrap(
            spacing: 10,
            runSpacing: 8,
            alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: primary.withValues(alpha: 0.45)),
                ),
                child: Text(
                  brand,
                  style: TextStyle(
                    color: primary,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                    fontSize: 13,
                  ),
                ),
              ),
              Text(
                role,
                textAlign: isMobile ? TextAlign.center : TextAlign.start,
                style: TextStyle(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
                  fontWeight: FontWeight.w600,
                  fontSize: isMobile ? 13 : 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Titre principal
          Text(
            hero.title,
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
            style: (isMobile
                    ? theme.textTheme.headlineMedium
                    : theme.textTheme.displaySmall)
                ?.copyWith(
              fontWeight: FontWeight.w800,
              height: 1.18,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 16),

          // Sous-titre
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ResponsiveText.bodyLarge(
              hero.subtitle,
              textAlign: isMobile ? TextAlign.center : TextAlign.start,
              style: TextStyle(
                height: 1.6,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.82),
              ),
            ),
          ),
          const SizedBox(height: 10),
          ResponsiveText.bodyMedium(
            tagline,
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
            style: TextStyle(
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w600,
              color: secondary,
            ),
          ),
          const SizedBox(height: 24),

          // Bandeau des 5 piliers
          Wrap(
            spacing: 10,
            runSpacing: 8,
            alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
            children: [
              for (final pillar in hero.pillars)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: theme.colorScheme.outline.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Text(
                    pillar,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.92),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 30),

          // 2 CTAs uniquement
          Wrap(
            spacing: 14,
            runSpacing: 12,
            alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
            children: [
              FilledButton.icon(
                onPressed: () => context.go(hero.primaryCtaRoute),
                icon: const Icon(Icons.mail_outline),
                label: Text(hero.primaryCtaLabel),
                style: FilledButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 22 : 28,
                    vertical: isMobile ? 15 : 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => context.go(hero.secondaryCtaRoute),
                icon: const Icon(Icons.architecture_outlined),
                label: Text(hero.secondaryCtaLabel),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 22 : 28,
                    vertical: isMobile ? 15 : 18,
                  ),
                  side: BorderSide(color: primary, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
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
