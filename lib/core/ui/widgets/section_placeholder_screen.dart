import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'responsive_text.dart';
import 'seo_wrapper.dart';

/// Écran de transition propre pour les pages qui seront enrichies
/// dans les missions suivantes (Expertises M3, Méthodologie M4, À propos M6).
class SectionPlaceholderScreen extends StatelessWidget {
  const SectionPlaceholderScreen({
    super.key,
    required this.title,
    required this.seoTitle,
    required this.seoDescription,
    required this.seoUrl,
    required this.subtitle,
    required this.icon,
    required this.highlights,
    this.secondaryRoute,
    this.secondaryLabel,
  });

  final String title;
  final String seoTitle;
  final String seoDescription;
  final String seoUrl;
  final String subtitle;
  final IconData icon;
  final List<String> highlights;
  final String? secondaryRoute;
  final String? secondaryLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SeoWrapper(
      title: seoTitle,
      description: seoDescription,
      url: seoUrl,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: theme.colorScheme.primary.withValues(alpha: 0.25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child:
                        Icon(icon, color: theme.colorScheme.primary, size: 28),
                  ),
                  const SizedBox(height: 20),
                  ResponsiveText.headlineSmall(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ResponsiveText.bodyMedium(
                    subtitle,
                    style: TextStyle(
                      height: 1.6,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 24),
                  for (final item in highlights)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 18,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ResponsiveText.bodyMedium(item),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 28),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      FilledButton.icon(
                        onPressed: () => context.go('/contact'),
                        icon: const Icon(Icons.mail_outline),
                        label: const Text('Présenter mon projet'),
                      ),
                      if (secondaryRoute != null && secondaryLabel != null)
                        OutlinedButton.icon(
                          onPressed: () => context.go(secondaryRoute!),
                          icon: const Icon(Icons.arrow_forward),
                          label: Text(secondaryLabel!),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
